/**
 * Unified verification and benchmark runner for deck/codework/.
 *
 * Usage:
 *   node task/run.ts [--lang <slug>] [--bench <id>] [--profile verify|bench] [--runs <n>] [--out <json>]
 */

import fs from 'node:fs'
import path from 'node:path'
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
  timing?: TimingStats
  casesPassed?: number
  casesTotal?: number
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

async function execCommand(
  command: readonly string[],
  cwd: string,
  timeoutMs: number,
  measureRss: boolean,
): Promise<{ status: number; stdout: string; stderr: string; elapsedMs: number; peakRssKb: number | null }> {
  const useMacTime = measureRss && process.platform === 'darwin' && fs.existsSync('/usr/bin/time')
  const bin = useMacTime ? '/usr/bin/time' : command[0]!
  const args = useMacTime ? ['-l', ...command] : command.slice(1)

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
      const stdout = Buffer.concat(stdoutChunks).toString('utf8')
      const stderr = Buffer.concat(stderrChunks).toString('utf8')
      resolve({
        status: timedOut ? -1 : (code ?? -1),
        stdout,
        stderr: timedOut ? `Timed out after ${timeoutMs}ms\n${stderr}` : stderr,
        elapsedMs,
        peakRssKb: useMacTime ? parsePeakRssKb(stderr) : null,
      })
    })
  })
}

async function runBenchmarkForLanguage(opts: {
  rootDir: string
  manifest: LanguageManifest
  toolchainVersion: string
  benchmark: BenchmarkId
  fixtures: GeneratedFixtures
  profile: 'verify' | 'bench'
  runs: number
}): Promise<BenchmarkReport> {
  const { rootDir, manifest, toolchainVersion, benchmark, fixtures, profile, runs } = opts
  const benchDir = path.join(rootDir, 'base', manifest.slug, benchmark)
  const sourcePath = path.join(benchDir, manifest.entry)

  if (!fs.existsSync(sourcePath)) {
    return {
      language: manifest.slug,
      benchmark,
      status: 'missing_implementation',
      toolchainVersion,
      error: `Missing ${sourcePath}`,
    }
  }

  const buildDir = path.join(rootDir, 'tmp', 'build', manifest.slug, benchmark)
  fs.mkdirSync(buildDir, { recursive: true })

  const artifactPath = path.join(buildDir, manifest.artifactFile ?? 'program')
  const templateVars: Record<string, string> = {
    source: sourcePath,
    benchDir,
    buildDir,
    artifact: artifactPath,
    rootDir,
  }

  const sourceFiles = [
    sourcePath,
    ...(manifest.extraFiles ?? []).map(f => path.join(benchDir, f)).filter(p => fs.existsSync(p)),
  ]
  const sourceMetrics = measureSource(sourceFiles)

  let buildMs = 0
  if (manifest.buildCommand && manifest.buildCommand.length > 0) {
    const cmd = expandTemplate(manifest.buildCommand, templateVars)
    const buildRes = await execCommand(cmd, benchDir, 90_000, false)
    buildMs = Number(buildRes.elapsedMs.toFixed(2))
    if (buildRes.status !== 0) {
      return {
        language: manifest.slug,
        benchmark,
        status: 'fail',
        toolchainVersion,
        buildMs,
        source: sourceMetrics,
        error: `Build failed (exit ${buildRes.status}): ${buildRes.stderr.slice(0, 600)}`,
      }
    }
  }

  const artifactBytes = fs.existsSync(artifactPath) ? fs.statSync(artifactPath).size : undefined
  const baseRunCmd = expandTemplate(manifest.runCommand, templateVars)

  const runOnce = async (args: string[], measureRss: boolean) => {
    return await execCommand([...baseRunCmd, ...args], benchDir, 45_000, measureRss)
  }

  let casesPassed = 0
  let casesTotal = 0
  const samplesMs: number[] = []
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
    const outputPgm = path.join(buildDir, 'output.pgm')
    for (let r = 0; r < runs; r++) {
      const err = await checkCase(
        [inputPath, outputPgm, String(outW), String(outH), '2'],
        out => validateImageProcessing(inputPath, outputPgm, outW, outH, out),
        true,
      )
      if (err) return failReport(err)
    }
  }

  return {
    language: manifest.slug,
    benchmark,
    status: 'pass',
    toolchainVersion,
    buildMs,
    artifactBytes,
    source: sourceMetrics,
    timing: summarizeTimings(samplesMs, peakRssKb),
    casesPassed,
    casesTotal,
  }
}

function parseCliArgs(argv: readonly string[]) {
  let langFilter: string | null = null
  let benchFilter: string | null = null
  let profile: 'verify' | 'bench' = 'verify'
  let runs = 1
  let outPath: string | null = null

  for (let i = 0; i < argv.length; i++) {
    const arg = argv[i]!
    if (arg === '--lang' && argv[i + 1]) langFilter = argv[++i]!
    else if (arg === '--bench' && argv[i + 1]) benchFilter = argv[++i]!
    else if (arg === '--profile' && (argv[i + 1] === 'verify' || argv[i + 1] === 'bench')) {
      profile = argv[++i] as 'verify' | 'bench'
    } else if (arg === '--runs' && argv[i + 1]) {
      runs = Math.max(1, Number(argv[++i]))
    } else if (arg === '--out' && argv[i + 1]) {
      outPath = argv[++i]!
    }
  }
  return { langFilter, benchFilter, profile, runs, outPath }
}

async function main() {
  const rootDir = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..')
  const { langFilter, benchFilter, profile, runs, outPath } = parseCliArgs(process.argv.slice(2))
  const fixtures = ensureFixtures(rootDir)

  const baseDir = path.join(rootDir, 'base')
  if (!fs.existsSync(baseDir)) {
    console.error(`No language directories found at ${baseDir}`)
    process.exit(1)
  }

  const languageDirs = fs
    .readdirSync(baseDir)
    .filter(name => fs.existsSync(path.join(baseDir, name, 'language.json')))
    .filter(name => !langFilter || name === langFilter)
    .sort()

  const selectedBenchmarks = BENCHMARKS.filter(b => !benchFilter || b === benchFilter)
  const reports: BenchmarkReport[] = []
  let failures = 0
  let passed = 0
  let missingToolchains = 0

  for (const lang of languageDirs) {
    const manifestPath = path.join(baseDir, lang, 'language.json')
    const manifest = JSON.parse(fs.readFileSync(manifestPath, 'utf8')) as LanguageManifest
    const probe = probeToolchain(manifest.versionCommand)

    if (!probe.ok) {
      missingToolchains++
      console.log(`[${lang}] toolchain_missing (${manifest.versionCommand.join(' ')})`)
      for (const benchmark of selectedBenchmarks) {
        const sourcePath = path.join(baseDir, lang, benchmark, manifest.entry)
        reports.push({
          language: lang,
          benchmark,
          status: fs.existsSync(sourcePath) ? 'toolchain_missing' : 'missing_implementation',
          source: fs.existsSync(sourcePath) ? measureSource([sourcePath]) : undefined,
        })
      }
      continue
    }

    console.log(`\n=== ${manifest.name} (${probe.version}) ===`)
    for (const benchmark of selectedBenchmarks) {
      const report = await runBenchmarkForLanguage({
        rootDir,
        manifest,
        toolchainVersion: probe.version,
        benchmark,
        fixtures,
        profile,
        runs,
      })
      reports.push(report)
      if (report.status === 'pass') {
        passed++
        const buildStr = report.buildMs ? `build ${report.buildMs}ms` : 'no-build'
        const rssStr = report.timing?.peakRssKb ? `${report.timing.peakRssKb}KB` : '-'
        console.log(
          `  PASS  ${benchmark.padEnd(26)} ${String(report.timing?.medianMs ?? 0).padStart(7)}ms  ${buildStr.padEnd(14)} rss ${rssStr.padStart(8)}  lines ${String(report.source?.nonEmptyLines ?? 0).padStart(4)}`,
        )
      } else {
        failures++
        console.log(`  FAIL  ${benchmark.padEnd(26)} ${report.error ?? report.status}`)
      }
    }
  }

  console.log(`\nSummary: ${passed} passed, ${failures} failed, ${missingToolchains} toolchain(s) not installed locally`)

  if (outPath) {
    fs.mkdirSync(path.dirname(outPath), { recursive: true })
    fs.writeFileSync(
      outPath,
      JSON.stringify(
        {
          generatedAt: new Date().toISOString(),
          platform: `${process.platform}-${process.arch}`,
          profile,
          runs,
          reports,
        },
        null,
        2,
      ) + '\n',
      'utf8',
    )
    console.log(`Report written: ${outPath}`)
  }

  if (failures > 0) process.exit(1)
}

void main()
