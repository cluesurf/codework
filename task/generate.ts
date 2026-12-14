/**
 * Deterministic dataset generator for the 8 core codework benchmarks.
 * Uses a pinned Mulberry32 PRNG so every machine produces identical fixtures.
 */

import fs from 'node:fs'
import path from 'node:path'
import { fileURLToPath } from 'node:url'

export interface JobSpec {
  id: string
  timeoutMs: number
  delayMs: number
  status: number
  value: number
}

export interface GeneratedFixtures {
  directory: string
  wordEmptyPath: string
  wordVerifyPath: string
  wordBenchPath: string
  matrixSmallPath: string
  matrixVerifyPath: string
  matrixBenchPath: string
  expressionsPath: string
  jobsVerifyPath: string
  jobsVerifySpecs: JobSpec[]
  jobsBenchPath: string
  jobsBenchSpecs: JobSpec[]
  imageVerifyPath: string
  imageBenchPath: string
}

function createPrng(seed: number): () => number {
  let state = seed >>> 0
  return () => {
    state = (state + 0x6d2b79f5) >>> 0
    let t = Math.imul(state ^ (state >>> 15), 1 | state)
    t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296
  }
}

const WORD_VOCAB: readonly string[] = [
  'alpha', 'beta', 'gamma', 'delta', 'epsilon', 'zeta', 'theta', 'lambda',
  'sigma', 'omega', 'matrix', 'vector', 'tensor', 'kernel', 'pixel', 'shader',
  'parser', 'lexer', 'syntax', 'grammar', 'token', 'stream', 'buffer', 'arena',
  'memory', 'thread', 'worker', 'channel', 'future', 'async', 'queue', 'stack',
  'graph', 'tree', 'node', 'edge', 'vertex', 'cache', 'index', 'search',
  'bench', 'verify', 'proof', 'model', 'field', 'record', 'union', 'struct',
  'slice', 'range', 'bound', 'check', 'guard', 'match', 'route', 'table',
  'frame', 'layer', 'mesh', 'pulse', 'signal', 'clock', 'scale', 'prime',
]

function generateWordCorpus(wordCount: number, seed: number): string {
  const rand = createPrng(seed)
  const lines: string[] = []
  let current: string[] = []
  for (let i = 0; i < wordCount; i++) {
    // Zipf-like skew so top words have distinct counts and deterministic ties also occur
    const u = rand()
    const idx = Math.min(
      WORD_VOCAB.length - 1,
      Math.floor(Math.pow(u, 2.2) * WORD_VOCAB.length),
    )
    let word = WORD_VOCAB[idx]!
    const casing = rand()
    if (casing < 0.15) word = word.toUpperCase()
    else if (casing < 0.35) word = word[0]!.toUpperCase() + word.slice(1)
    const punct = rand()
    const suffix =
      punct < 0.1 ? ',' : punct < 0.16 ? '.' : punct < 0.2 ? ':42' : punct < 0.24 ? '—café' : ''
    current.push(word + suffix)
    if (current.length >= 12) {
      lines.push(current.join(' '))
      current = []
    }
  }
  if (current.length > 0) lines.push(current.join(' '))
  return lines.join('\n') + '\n'
}

function generateMatrixFile(size: number, seed: number): string {
  const rand = createPrng(seed)
  const lines: string[] = [String(size)]
  for (let m = 0; m < 2; m++) {
    for (let r = 0; r < size; r++) {
      const row: string[] = []
      for (let c = 0; c < size; c++) {
        // Exact 2-decimal values so text serialization is completely lossless
        const value = (Math.floor(rand() * 2001) - 1000) / 100
        row.push(value.toFixed(2))
      }
      lines.push(row.join(' '))
    }
  }
  return lines.join('\n') + '\n'
}

function generateExpressionsFile(): string {
  const lines = [
    '# Standardized S-expression evaluation suite (valid + error cases)',
    '42',
    '-3.5',
    '(neg 7.25)',
    '(+ 12 30)',
    '(- 10 25)',
    '(* 3.5 4)',
    '(/ 22 4)',
    '(+ (* 3 4) (- 10 2))',
    '(let x 5 (+ x 10))',
    '(let x 5 (let y (* x 2) (+ x y)))',
    '(let x 10 (+ (let x 3 (* x 4)) x))',
    '(call abs (neg 19.5))',
    '(call min 12 4.5)',
    '(call max -8 -2.25)',
    '(call pow 2 10)',
    '(call clamp (call abs (- 2 15)) 0 10)',
    '(let lo -5 (let hi 5 (call clamp -12 lo hi)))',
    '(let a 6 (let b 8 (call pow (+ (* a a) (* b b)) 0.5)))',
    '(- 0 0)',
    '(* -0.0 5)',
    '# Structured error cases',
    '(/ 10 (- 5 5))',
    '(+ unknown_var 1)',
    '(let x 1 (+ x y))',
    '(call bogus 1 2)',
    '(call abs 1 2)',
    '(call clamp 1 2)',
    '(+ 1 2 3)',
    '(neg 1 2)',
    '(+ 1 2',
    '()',
    '(let 123 4 5)',
    '(unknownop 1 2)',
    '(+ 1 2) 3',
  ]
  return lines.join('\n') + '\n'
}

function generateJobs(count: number, seed: number): JobSpec[] {
  const rand = createPrng(seed)
  const specs: JobSpec[] = []
  for (let i = 0; i < count; i++) {
    const id = `job-${String(i + 1).padStart(3, '0')}`
    if (i === Math.floor(count / 3)) {
      specs.push({ id, timeoutMs: 400, delayMs: 25, status: 500, value: 0 })
    } else if (i === Math.floor((2 * count) / 3)) {
      // Deliberate timeout: server sleeps 220ms, client timeout is 45ms
      specs.push({ id, timeoutMs: 45, delayMs: 220, status: 200, value: 999 })
    } else {
      const delayMs = 20 + Math.floor(rand() * 35)
      const value = 10 + Math.floor(rand() * 990)
      specs.push({ id, timeoutMs: 600, delayMs, status: 200, value })
    }
  }
  return specs
}

function writeJobsFile(filePath: string, specs: JobSpec[]): void {
  const lines = ['# job_id timeout_ms', ...specs.map(s => `${s.id} ${s.timeoutMs}`)]
  fs.writeFileSync(filePath, lines.join('\n') + '\n', 'utf8')
}

function generatePpmScene(width: number, height: number): Buffer {
  const header = Buffer.from(`P6\n${width} ${height}\n255\n`, 'ascii')
  const pixels = Buffer.alloc(width * height * 3)
  const cx = width * 0.5
  const cy = height * 0.5
  const radius = Math.min(width, height) * 0.28

  for (let y = 0; y < height; y++) {
    for (let x = 0; x < width; x++) {
      const dx = x - cx
      const dy = y - cy
      const dist = Math.hypot(dx, dy)
      // Sky gradient + ridge silhouette + sharp geometric circle + corner square
      const ridge =
        height * 0.62 -
        Math.sin((x / width) * Math.PI * 3) * (height * 0.14) -
        Math.cos((x / width) * Math.PI * 7) * (height * 0.04)

      let r = Math.floor((x / Math.max(1, width - 1)) * 90 + 20)
      let g = Math.floor((y / Math.max(1, height - 1)) * 110 + 40)
      let b = 150

      if (y > ridge) {
        r = 45 + ((x * 3 + y) % 30)
        g = 80 + ((x + y * 2) % 35)
        b = 50
      }

      if (Math.abs(dist - radius) < Math.max(2, width * 0.03)) {
        r = 240
        g = 210
        b = 60
      } else if (dist < radius * 0.45) {
        r = 220
        g = 70
        b = 90
      }

      if (x >= Math.floor(width * 0.1) && x <= Math.floor(width * 0.25) &&
          y >= Math.floor(height * 0.12) && y <= Math.floor(height * 0.28)) {
        r = 250
        g = 250
        b = 250
      }

      const offset = (y * width + x) * 3
      pixels[offset] = Math.max(0, Math.min(255, r))
      pixels[offset + 1] = Math.max(0, Math.min(255, g))
      pixels[offset + 2] = Math.max(0, Math.min(255, b))
    }
  }
  return Buffer.concat([header, pixels])
}

export function ensureFixtures(rootDir: string): GeneratedFixtures {
  const directory = path.join(rootDir, 'tmp', 'fixtures')
  fs.mkdirSync(directory, { recursive: true })

  const wordEmptyPath = path.join(directory, 'words-empty.txt')
  const wordVerifyPath = path.join(directory, 'words-verify.txt')
  const wordBenchPath = path.join(directory, 'words-bench.txt')
  const matrixSmallPath = path.join(directory, 'matrix-16.txt')
  const matrixVerifyPath = path.join(directory, 'matrix-64.txt')
  const matrixBenchPath = path.join(directory, 'matrix-128.txt')
  const expressionsPath = path.join(directory, 'expressions.sexp')
  const jobsVerifyPath = path.join(directory, 'jobs-verify.txt')
  const jobsBenchPath = path.join(directory, 'jobs-bench.txt')
  const imageVerifyPath = path.join(directory, 'scene-64.ppm')
  const imageBenchPath = path.join(directory, 'scene-256.ppm')

  if (!fs.existsSync(wordEmptyPath)) fs.writeFileSync(wordEmptyPath, '', 'utf8')
  if (!fs.existsSync(wordVerifyPath)) fs.writeFileSync(wordVerifyPath, generateWordCorpus(6000, 101), 'utf8')
  if (!fs.existsSync(wordBenchPath)) fs.writeFileSync(wordBenchPath, generateWordCorpus(80000, 202), 'utf8')

  if (!fs.existsSync(matrixSmallPath)) fs.writeFileSync(matrixSmallPath, generateMatrixFile(16, 303), 'utf8')
  if (!fs.existsSync(matrixVerifyPath)) fs.writeFileSync(matrixVerifyPath, generateMatrixFile(64, 404), 'utf8')
  if (!fs.existsSync(matrixBenchPath)) fs.writeFileSync(matrixBenchPath, generateMatrixFile(128, 505), 'utf8')

  if (!fs.existsSync(expressionsPath)) fs.writeFileSync(expressionsPath, generateExpressionsFile(), 'utf8')

  const jobsVerifySpecs = generateJobs(12, 606)
  const jobsBenchSpecs = generateJobs(24, 707)
  writeJobsFile(jobsVerifyPath, jobsVerifySpecs)
  writeJobsFile(jobsBenchPath, jobsBenchSpecs)

  if (!fs.existsSync(imageVerifyPath)) fs.writeFileSync(imageVerifyPath, generatePpmScene(64, 64))
  if (!fs.existsSync(imageBenchPath)) fs.writeFileSync(imageBenchPath, generatePpmScene(256, 256))

  return {
    directory,
    wordEmptyPath,
    wordVerifyPath,
    wordBenchPath,
    matrixSmallPath,
    matrixVerifyPath,
    matrixBenchPath,
    expressionsPath,
    jobsVerifyPath,
    jobsVerifySpecs,
    jobsBenchPath,
    jobsBenchSpecs,
    imageVerifyPath,
    imageBenchPath,
  }
}

const isMain = process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)
if (isMain) {
  const rootDir = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..')
  const fixtures = ensureFixtures(rootDir)
  console.log(`Generated deterministic fixtures in ${fixtures.directory}`)
}
