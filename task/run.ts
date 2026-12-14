/**
 * Unified verification and benchmark runner for deck/codework/.
 *
 * Usage:
 *   node task/run.ts [--language <slug>] [--benchmark <id>] [--profile verify|bench] [--runs <n>] [--iterations <k>] [--output <json>]
 */

import fs from 'node:fs'
import os from 'node:os'
import path from 'node:path'
import { createHash, randomUUID } from 'node:crypto'
import { spawn, spawnSync } from 'node:child_process'
import { fileURLToPath } from 'node:url'
import { ensureFixtures, type GeneratedFixtures } from './generate.ts'
import { startJobServer } from './server.ts'
import {
  validateBinaryTrees,
  validateConcurrentTasks,
  validateExpressionEvaluator,
  validateHelloWorld,
  validateImageProcessing,
  validateMatrixMultiplication,
  validatePrimeSieve,
  validateWordFrequency,
  type ValidationResult,
} from './validate.ts'
import { measureSource, parsePeakRssKb, summarizeTimings, type SourceMetrics, type TimingStats } from './metrics.ts'

export interface LanguageManifest {
  slug: string
  name: string
  category: 'standard' | 'idiomatic' | 'optimized'
  tags: string[]
  entry: string
  codeEntry?: string
  testEntry?: string
  extraFiles?: string[]
  versionCommand: string[]
  buildCommand?: string[]
  runCommand: string[]
  artifactFile?: string
}

export interface BenchmarkReport {
  language: string
  benchmark: string
  status: 'pass' | 'fail' | 'toolchain_missing' | 'missing_implementation'
  toolchainVersion?: string
  buildMs?: number
  artifactBytes?: number
  source?: SourceMetrics
  codeSource?: SourceMetrics
  timing?: TimingStats
  iterations?: number
  casesPassed?: number
  casesTotal?: number
  computeMicroseconds?: number | null
  sourceHash?: string
  specHash?: string
  error?: string
}

const BENCHMARKS = [
  '01-hello-world',
  '02-prime-sieve',
  '03-binary-trees',
  '04-word-frequency',
  '05-matrix-multiplication',
  '06-expression-evaluator',
  '07-concurrent-tasks',
  '08-image-processing',
] as const

type BenchmarkId = (typeof BENCHMARKS)[number]

function expandTemplate(
  parts: readonly string[],
  vars: Record<string, string>,
): string[] {
  return parts.map(part =>
    part.replace(/\{([a-zA-Z0-9_]+)\}/g, (_, key: string) => vars[key] ?? ''),
  )
}

function probeToolchain(versionCommand: readonly string[]): { ok: boolean; version: string } {
  const [cmd, ...args] = versionCommand
  if (!cmd) return { ok: false, version: 'missing' }
  const res = spawnSync(cmd, args, { encoding: 'utf8', timeout: 10_000 })
  if (res.error || res.status !== 0) {
    return { ok: false, version: 'missing' }
  }
  const combined = `${res.stdout ?? ''}\n${res.stderr ?? ''}`.trim()
  const firstLine = combined.split(/\r?\n/).find(line => line.trim().length > 0) ?? 'installed'
  return { ok: true, version: firstLine.trim() }
}

const RUST_MEASURER_PATH = path.resolve(
  path.dirname(fileURLToPath(import.meta.url)),
  '..',
  'tool',
  'runner',
  'target',
  'release',
  'test',
)

async function execCommand(
  command: readonly string[],
  cwd: string,
  timeoutMs: number,
  measureRss: boolean,
): Promise<{ status: number; stdout: string; stderr: string; elapsedMs: number; peakRssKb: number | null }> {
  const useRustMeasurer = measureRss && fs.existsSync(RUST_MEASURER_PATH)
  const useMacTime = !useRustMeasurer && measureRss && process.platform === 'darwin' && fs.existsSync('/usr/bin/time')
  const bin = useRustMeasurer ? RUST_MEASURER_PATH : useMacTime ? '/usr/bin/time' : command[0]!
  const args = useRustMeasurer
    ? ['--runs', '1', '--capture-stdout', '--directory', cwd, '--', ...command]
    : useMacTime
      ? ['-l', ...command]
      : command.slice(1)

  const started = performance.now()
  return await new Promise(resolve => {
    const child = spawn(bin, args, { cwd, stdio: ['ignore', 'pipe', 'pipe'] })
    const stdoutChunks: Buffer[] = []
    const stderrChunks: Buffer[] = []
    let timedOut = false

    const timer = setTimeout(() => {
      timedOut = true
      child.kill('SIGKILL')
    }, timeoutMs)

    child.stdout.on('data', chunk => stdoutChunks.push(chunk))
    child.stderr.on('data', chunk => stderrChunks.push(chunk))

    child.on('error', error => {
      clearTimeout(timer)
      resolve({
        status: -1,
        stdout: '',
        stderr: error.message,
        elapsedMs: performance.now() - started,
        peakRssKb: null,
      })
    })

    child.on('close', code => {
      clearTimeout(timer)
      const elapsedMs = performance.now() - started
      const rawStdout = Buffer.concat(stdoutChunks).toString('utf8')
      const rawStderr = Buffer.concat(stderrChunks).toString('utf8')
      if (useRustMeasurer && !timedOut) {
        try {
          const parsed = JSON.parse(rawStdout) as {
            samples?: Array<{
              exit_code: number
              wall_milliseconds: number
              peak_rss_kilobytes: number
            }>
            stdout?: string | null
            stderr?: string | null
          }
          const sample = parsed.samples?.[0]
          if (sample) {
            resolve({
              status: sample.exit_code,
              stdout: parsed.stdout ?? '',
              stderr: parsed.stderr ?? '',
              elapsedMs: sample.wall_milliseconds,
              peakRssKb: sample.peak_rss_kilobytes,
            })
            return
          }
        } catch {
          // Fall through to raw output on parse failure
        }
      }
      resolve({
        status: timedOut ? -1 : (code ?? -1),
        stdout: rawStdout,
        stderr: timedOut ? `Timed out after ${timeoutMs}ms\n${rawStderr}` : rawStderr,
        elapsedMs,
        peakRssKb: useMacTime ? parsePeakRssKb(rawStderr) : null,
      })
    })
  })
}

async function runBenchmarkForLanguage(options: {
  rootDirectory: string
  manifest: LanguageManifest
  toolchainVersion: string
  benchmark: BenchmarkId
  fixtures: GeneratedFixtures
  profile: 'verify' | 'bench'
  runs: number
  iterations: number
}): Promise<BenchmarkReport> {
  const { rootDirectory, manifest, toolchainVersion, benchmark, fixtures, profile, runs, iterations } = options
  const nestedBenchmarkDirectory = path.join(rootDirectory, 'base', manifest.slug, 'benchmarks', benchmark)
  const legacyBenchmarkDirectory = path.join(rootDirectory, 'base', manifest.slug, benchmark)
  const benchmarkDirectory = fs.existsSync(nestedBenchmarkDirectory)
    ? nestedBenchmarkDirectory
    : legacyBenchmarkDirectory
  const testEntryPath = manifest.testEntry
    ? path.join(benchmarkDirectory, manifest.testEntry)
    : null
  const codeEntryPath = manifest.codeEntry
    ? path.join(benchmarkDirectory, manifest.codeEntry)
    : null
  const legacyEntryPath = path.join(benchmarkDirectory, manifest.entry)
  const sourcePath =
    testEntryPath && fs.existsSync(testEntryPath) ? testEntryPath : legacyEntryPath
  const pureCodePath =
    codeEntryPath && fs.existsSync(codeEntryPath) ? codeEntryPath : null

  if (!fs.existsSync(sourcePath)) {
    return {
      language: manifest.slug,
      benchmark,
      status: 'missing_implementation',
      toolchainVersion,
      error: `Missing ${sourcePath}`,
    }
  }

  const buildDirectory = path.join(rootDirectory, 'tmp', 'build', manifest.slug, benchmark)
  fs.mkdirSync(buildDirectory, { recursive: true })

  const artifactPath = path.join(buildDirectory, manifest.artifactFile ?? 'program')
  const templateVars: Record<string, string> = {
    source: sourcePath,
    code: pureCodePath ?? sourcePath,
    benchmark,
    benchDir: benchmarkDirectory,
    benchmarkDirectory,
    buildDir: buildDirectory,
    buildDirectory,
    artifact: artifactPath,
    rootDir: rootDirectory,
    rootDirectory,
  }

  const sourceFiles = [
    ...(pureCodePath ? [pureCodePath] : []),
    sourcePath,
    ...(manifest.extraFiles ?? [])
      .map(file => path.join(benchmarkDirectory, file))
      .filter(filePath => fs.existsSync(filePath)),
  ]
  const uniqueSourceFiles = [...new Set(sourceFiles)]
  const sourceMetrics = measureSource(uniqueSourceFiles)
  const codeSourceMetrics = pureCodePath ? measureSource([pureCodePath]) : undefined

  const sourceHasher = createHash('sha256')
  for (const filePath of [...uniqueSourceFiles].sort()) {
    sourceHasher.update(path.basename(filePath))
    sourceHasher.update('\0')
    sourceHasher.update(fs.readFileSync(filePath))
    sourceHasher.update('\0')
  }
  sourceHasher.update(JSON.stringify({ build: manifest.buildCommand ?? [], run: manifest.runCommand }))
  const sourceHash = sourceHasher.digest('hex')

  const specFile = path.join(rootDirectory, 'rule', benchmark, 'benchmark.json')
  const specHash = fs.existsSync(specFile)
    ? createHash('sha256').update(fs.readFileSync(specFile)).digest('hex')
    : undefined

  let buildMs = 0
  if (manifest.buildCommand && manifest.buildCommand.length > 0) {
    const cmd = expandTemplate(manifest.buildCommand, templateVars)
    const buildRes = await execCommand(cmd, benchmarkDirectory, 90_000, false)
    buildMs = Number(buildRes.elapsedMs.toFixed(2))
    if (buildRes.status !== 0) {
      return {
        language: manifest.slug,
        benchmark,
        status: 'fail',
        toolchainVersion,
        buildMs,
        source: sourceMetrics,
        codeSource: codeSourceMetrics,
        error: `Build failed (exit ${buildRes.status}): ${buildRes.stderr.slice(0, 600)}`,
      }
    }
  }

  const artifactBytes = fs.existsSync(artifactPath) ? fs.statSync(artifactPath).size : undefined
  const baseRunCmd = expandTemplate(manifest.runCommand, templateVars)

  const runOnce = async (args: string[], measureRss: boolean) => {
    const extraArgs = iterations > 1 && pureCodePath ? ['--iterations', String(iterations)] : []
    return await execCommand([...baseRunCmd, ...args, ...extraArgs], benchmarkDirectory, 45_000, measureRss)
  }

  let casesPassed = 0
  let casesTotal = 0
  const samplesMs: number[] = []
  const computeSamplesUs: number[] = []
  let peakRssKb: number | null = null

  const checkCase = async (
    args: string[],
    validator: (stdout: string) => ValidationResult,
    recordTiming: boolean,
  ): Promise<string | null> => {
    casesTotal++
    const res = await runOnce(args, recordTiming)
    if (res.status !== 0) {
      return `Exit ${res.status} on args [${args.join(' ')}]: ${res.stderr.slice(0, 400)}`
    }
    const validation = validator(res.stdout)
    if (!validation.ok) {
      return validation.reason ?? 'Validation failed'
    }
    casesPassed++
    if (recordTiming) {
      samplesMs.push(res.elapsedMs)
      const computeMatch = /CODEWORK_COMPUTE_US=(\d+)/.exec(res.stderr)
      if (computeMatch) {
        computeSamplesUs.push(Number(computeMatch[1]))
      }
      if (res.peakRssKb !== null) {
        peakRssKb = peakRssKb === null ? res.peakRssKb : Math.max(peakRssKb, res.peakRssKb)
      }
    }
    return null
  }

  const failReport = (error: string): BenchmarkReport => ({
    language: manifest.slug,
    benchmark,
    status: 'fail',
    toolchainVersion,
    buildMs,
    artifactBytes,
    source: sourceMetrics,
    casesPassed,
    casesTotal,
    error,
  })

  if (benchmark === '01-hello-world') {
    for (let r = 0; r < runs; r++) {
      const err = await checkCase([], validateHelloWorld, true)
      if (err) return failReport(err)
    }
  } else if (benchmark === '02-prime-sieve') {
    for (const limit of [0, 1, 2, 10, 1000]) {
      const err = await checkCase([String(limit)], out => validatePrimeSieve(limit, out), false)
      if (err) return failReport(err)
    }
    const targetLimit = profile === 'bench' ? 1_000_000 : 100_000
    for (let r = 0; r < runs; r++) {
      const err = await checkCase([String(targetLimit)], out => validatePrimeSieve(targetLimit, out), true)
      if (err) return failReport(err)
    }
  } else if (benchmark === '03-binary-trees') {
    const errSmall = await checkCase(['6'], out => validateBinaryTrees(6, out), false)
    if (errSmall) return failReport(errSmall)
    const targetDepth = profile === 'bench' ? 14 : 10
    for (let r = 0; r < runs; r++) {
      const err = await checkCase([String(targetDepth)], out => validateBinaryTrees(targetDepth, out), true)
      if (err) return failReport(err)
    }
  } else if (benchmark === '04-word-frequency') {
    const errEmpty = await checkCase(
      [fixtures.wordEmptyPath, '5'],
      out => validateWordFrequency(fixtures.wordEmptyPath, 5, out),
      false,
    )
    if (errEmpty) return failReport(errEmpty)
    const targetPath = profile === 'bench' ? fixtures.wordBenchPath : fixtures.wordVerifyPath
    for (let r = 0; r < runs; r++) {
      const err = await checkCase(
        [targetPath, '10'],
        out => validateWordFrequency(targetPath, 10, out),
        true,
      )
      if (err) return failReport(err)
    }
  } else if (benchmark === '05-matrix-multiplication') {
    const errSmall = await checkCase(
      [fixtures.matrixSmallPath],
      out => validateMatrixMultiplication(fixtures.matrixSmallPath, out),
      false,
    )
    if (errSmall) return failReport(errSmall)
    const targetPath = profile === 'bench' ? fixtures.matrixBenchPath : fixtures.matrixVerifyPath
    for (let r = 0; r < runs; r++) {
      const err = await checkCase(
        [targetPath],
        out => validateMatrixMultiplication(targetPath, out),
        true,
      )
      if (err) return failReport(err)
    }
  } else if (benchmark === '06-expression-evaluator') {
    for (let r = 0; r < runs; r++) {
      const err = await checkCase(
        [fixtures.expressionsPath],
        out => validateExpressionEvaluator(fixtures.expressionsPath, out),
        true,
      )
      if (err) return failReport(err)
    }
  } else if (benchmark === '07-concurrent-tasks') {
    const specs = profile === 'bench' ? fixtures.jobsBenchSpecs : fixtures.jobsVerifySpecs
    const jobsPath = profile === 'bench' ? fixtures.jobsBenchPath : fixtures.jobsVerifyPath
    const concurrency = 4
    const server = await startJobServer(specs)
    try {
      for (let r = 0; r < runs; r++) {
        server.resetMetrics()
        const err = await checkCase(
          [server.baseUrl, jobsPath, String(concurrency)],
          out => validateConcurrentTasks(specs, concurrency, out, server.metrics()),
          true,
        )
        if (err) return failReport(err)
      }
    } finally {
      await server.close()
    }
  } else if (benchmark === '08-image-processing') {
    const inputPath = profile === 'bench' ? fixtures.imageBenchPath : fixtures.imageVerifyPath
    const outW = profile === 'bench' ? 128 : 48
    const outH = profile === 'bench' ? 128 : 48
    const outputPgm = path.join(buildDirectory, 'output.pgm')
    for (let r = 0; r < runs; r++) {
      const err = await checkCase(
        [inputPath, outputPgm, String(outW), String(outH), '2'],
        out => validateImageProcessing(inputPath, outputPgm, outW, outH, out),
        true,
      )
      if (err) return failReport(err)
    }
  }

  const computeMicroseconds =
    computeSamplesUs.length > 0
      ? [...computeSamplesUs].sort((a, b) => a - b)[Math.floor(computeSamplesUs.length / 2)]!
      : null

  return {
    language: manifest.slug,
    benchmark,
    status: 'pass',
    toolchainVersion,
    buildMs,
    artifactBytes,
    source: sourceMetrics,
    codeSource: codeSourceMetrics,
    timing: summarizeTimings(samplesMs, peakRssKb),
    iterations,
    casesPassed,
    casesTotal,
    computeMicroseconds,
    sourceHash,
    specHash,
  }
}

function parseCliArguments(argv: readonly string[]) {
  let languageFilter: string | null = null
  let benchmarkFilter: string | null = null
  let profile: 'verify' | 'bench' = 'verify'
  let runs = 1
  let iterations = 1
  let outputPath: string | null = null

  for (let i = 0; i < argv.length; i++) {
    const argument = argv[i]!
    if (argument === '--language' && argv[i + 1]) languageFilter = argv[++i]!
    else if (argument === '--benchmark' && argv[i + 1]) benchmarkFilter = argv[++i]!
    else if (argument === '--profile' && (argv[i + 1] === 'verify' || argv[i + 1] === 'bench')) {
      profile = argv[++i] as 'verify' | 'bench'
    } else if (argument === '--runs' && argv[i + 1]) {
      runs = Math.max(1, Number(argv[++i]))
    } else if (argument === '--iterations' && argv[i + 1]) {
      iterations = Math.max(1, Number(argv[++i]))
    } else if (argument === '--output' && argv[i + 1]) {
      outputPath = argv[++i]!
    }
  }
  return { languageFilter, benchmarkFilter, profile, runs, iterations, outputPath }
}

async function main() {
  const rootDirectory = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..')
  const { languageFilter, benchmarkFilter, profile, runs, iterations, outputPath } =
    parseCliArguments(process.argv.slice(2))
  const fixtures = ensureFixtures(rootDirectory)

  const baseDirectory = path.join(rootDirectory, 'base')
  if (!fs.existsSync(baseDirectory)) {
    console.error(`No language directories found at ${baseDirectory}`)
    process.exit(1)
  }

  const languageDirectories = fs
    .readdirSync(baseDirectory)
    .filter(name => fs.existsSync(path.join(baseDirectory, name, 'language.json')))
    .filter(name => !languageFilter || name === languageFilter)
    .sort()

  const selectedBenchmarks = BENCHMARKS.filter(b => !benchmarkFilter || b === benchmarkFilter)
  const reports: BenchmarkReport[] = []
  let failures = 0
  let passed = 0
  let missingToolchains = 0

  for (const language of languageDirectories) {
    const manifestPath = path.join(baseDirectory, language, 'language.json')
    const manifest = JSON.parse(fs.readFileSync(manifestPath, 'utf8')) as LanguageManifest
    const probe = probeToolchain(manifest.versionCommand)

    if (!probe.ok) {
      missingToolchains++
      console.log(`[${language}] toolchain_missing (${manifest.versionCommand.join(' ')})`)
      for (const benchmark of selectedBenchmarks) {
        const nestedDirectory = path.join(baseDirectory, language, 'benchmarks', benchmark)
        const legacyDirectory = path.join(baseDirectory, language, benchmark)
        const benchmarkDirectory = fs.existsSync(nestedDirectory) ? nestedDirectory : legacyDirectory
        const testPath = manifest.testEntry
          ? path.join(benchmarkDirectory, manifest.testEntry)
          : null
        const codePath = manifest.codeEntry
          ? path.join(benchmarkDirectory, manifest.codeEntry)
          : null
        const legacyPath = path.join(benchmarkDirectory, manifest.entry)
        const sourcePath = testPath && fs.existsSync(testPath) ? testPath : legacyPath
        reports.push({
          language,
          benchmark,
          status: fs.existsSync(sourcePath) ? 'toolchain_missing' : 'missing_implementation',
          source: fs.existsSync(sourcePath) ? measureSource([sourcePath]) : undefined,
          codeSource: codePath && fs.existsSync(codePath) ? measureSource([codePath]) : undefined,
        })
      }
      continue
    }

    console.log(`\n=== ${manifest.name} (${probe.version}) ===`)
    for (const benchmark of selectedBenchmarks) {
      const report = await runBenchmarkForLanguage({
        rootDirectory,
        manifest,
        toolchainVersion: probe.version,
        benchmark,
        fixtures,
        profile,
        runs,
        iterations,
      })
      reports.push(report)
      if (report.status === 'pass') {
        passed++
        const buildStr = report.buildMs ? `build ${report.buildMs}ms` : 'no-build'
        const rssStr = report.timing?.peakRssKb ? `${report.timing.peakRssKb}KB` : '-'
        const lineCount = report.codeSource?.nonEmptyLines ?? report.source?.nonEmptyLines ?? 0
        console.log(
          `  PASS  ${benchmark.padEnd(26)} ${String(report.timing?.medianMs ?? 0).padStart(7)}ms  ${buildStr.padEnd(14)} rss ${rssStr.padStart(8)}  lines ${String(lineCount).padStart(4)}`,
        )
      } else {
        failures++
        console.log(`  FAIL  ${benchmark.padEnd(26)} ${report.error ?? report.status}`)
      }
    }
  }

  console.log(`\nSummary: ${passed} passed, ${failures} failed, ${missingToolchains} toolchain(s) not installed locally`)

  if (outputPath) {
    const cpuModel = os.cpus()[0]?.model?.trim() || `${process.platform}-${process.arch}`
    const memoryGigabytes = Math.round(os.totalmem() / (1024 * 1024 * 1024))
    const coreCount = os.cpus().length
    const machineSlug =
      process.env.CODEWORK_MACHINE_SLUG ||
      cpuModel
        .toLowerCase()
        .replace(/[^a-z0-9]+/g, '-')
        .replace(/^-+|-+$/g, '')
    const machineLabel = process.env.CODEWORK_MACHINE_LABEL || cpuModel
    const toMicroseconds = (ms: number | undefined): number | null =>
      ms === undefined || !Number.isFinite(ms) ? null : Math.round(ms * 1000)

    const payload = {
      schema_version: 1,
      machine: {
        slug: machineSlug,
        label: machineLabel,
        processor: cpuModel,
        architecture: process.arch,
        operating_system: process.platform,
        operating_system_version: os.release(),
        memory_gigabytes: memoryGigabytes,
        core_count: coreCount,
      },
      suite_run: {
        id: randomUUID(),
        profile,
        runs,
        iterations,
        runner_version: fs.existsSync(RUST_MEASURER_PATH) ? 'codework-runner/0.1.0' : 'node-runner/0.1.0',
        creation: {
          timestamp: new Date().toISOString(),
        },
      },
      results: reports.map(report => {
        const status =
          report.status === 'fail'
            ? report.error?.includes('build')
              ? 'build_error'
              : report.error?.includes('mismatch') || report.error?.includes('expected')
                ? 'output_mismatch'
                : 'runtime_error'
            : report.status
        return {
          language: report.language,
          benchmark: report.benchmark,
          status,
          toolchain_version: report.toolchainVersion ?? null,
          build_microseconds: toMicroseconds(report.buildMs),
          binary_bytes: report.artifactBytes ?? null,
          median_microseconds: toMicroseconds(report.timing?.medianMs),
          minimum_microseconds: toMicroseconds(report.timing?.minMs),
          maximum_microseconds: toMicroseconds(report.timing?.maxMs),
          mean_microseconds: toMicroseconds(report.timing?.meanMs),
          standard_deviation_microseconds: toMicroseconds(report.timing?.standardDeviationMs),
          sample_microseconds: report.timing?.samplesMs
            ? report.timing.samplesMs.map(sample => Math.round(sample * 1000))
            : [],
          compute_microseconds: report.computeMicroseconds ?? null,
          peak_memory_kilobytes: report.timing?.peakRssKb ?? null,
          source_lines: report.codeSource?.nonEmptyLines ?? report.source?.nonEmptyLines ?? null,
          source_bytes: report.codeSource?.bytes ?? report.source?.bytes ?? null,
          harness_lines: report.codeSource ? (report.source?.nonEmptyLines ?? null) : null,
          harness_bytes: report.codeSource ? (report.source?.bytes ?? null) : null,
          source_hash: report.sourceHash ?? null,
          spec_hash: report.specHash ?? null,
          error_message: report.error ?? null,
        }
      }),
    }

    fs.mkdirSync(path.dirname(outputPath), { recursive: true })
    fs.writeFileSync(outputPath, JSON.stringify(payload, null, 2) + '\n', 'utf8')
    console.log(`Report written: ${outputPath}`)
  }

  if (failures > 0) process.exit(1)
}

void main()
