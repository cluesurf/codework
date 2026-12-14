/**
 * Independent output validators for all 8 core codework benchmarks.
 * Never trusts self-reported claims from benchmark submissions.
 */

import fs from 'node:fs'
import type { JobSpec } from './generate.ts'
import type { ServerMetrics } from './server.ts'

export interface ValidationResult {
  ok: boolean
  reason?: string
}

function fail(reason: string): ValidationResult {
  return { ok: false, reason }
}

export function validateHelloWorld(stdout: string): ValidationResult {
  const trimmed = stdout.replace(/\r?\n$/, '')
  if (trimmed !== 'Hello, world!') {
    return fail(`Expected "Hello, world!", received ${JSON.stringify(trimmed)}`)
  }
  return { ok: true }
}

export function expectedPrimeSieve(limit: number): { count: number; lastPrime: number; sum: bigint } {
  if (limit < 2) return { count: 0, lastPrime: 0, sum: 0n }
  const isPrime = new Uint8Array(limit + 1)
  isPrime.fill(1, 2)
  for (let p = 2; p * p <= limit; p++) {
    if (isPrime[p]) {
      for (let m = p * p; m <= limit; m += p) isPrime[m] = 0
    }
  }
  let count = 0
  let lastPrime = 0
  let sum = 0n
  for (let i = 2; i <= limit; i++) {
    if (isPrime[i]) {
      count++
      lastPrime = i
      sum += BigInt(i)
    }
  }
  return { count, lastPrime, sum }
}

export function validatePrimeSieve(limit: number, stdout: string): ValidationResult {
  const expected = expectedPrimeSieve(limit)
  const expectedLine = `${expected.count} ${expected.lastPrime} ${expected.sum.toString()}`
  const actual = stdout.trim()
  if (actual !== expectedLine) {
    return fail(`Prime sieve(${limit}): expected "${expectedLine}", got "${actual}"`)
  }
  return { ok: true }
}

export function expectedBinaryTrees(maxDepth: number): string {
  const minDepth = 4
  const effectiveMax = maxDepth < minDepth + 2 ? minDepth + 2 : maxDepth
  const stretchDepth = effectiveMax + 1
  const check = (depth: number) => (2 ** (depth + 1)) - 1
  const lines: string[] = []
  lines.push(`stretch tree of depth ${stretchDepth}\t check: ${check(stretchDepth)}`)
  for (let depth = minDepth; depth <= effectiveMax; depth += 2) {
    const iterations = 1 << (effectiveMax - depth + minDepth)
    lines.push(`${iterations}\t trees of depth ${depth}\t check: ${iterations * check(depth)}`)
  }
  lines.push(`long lived tree of depth ${effectiveMax}\t check: ${check(effectiveMax)}`)
  return lines.join('\n')
}

export function validateBinaryTrees(maxDepth: number, stdout: string): ValidationResult {
  const expected = expectedBinaryTrees(maxDepth)
  const actual = stdout.trim().replace(/\r\n/g, '\n')
  if (actual !== expected) {
    return fail(`Binary trees(${maxDepth}) mismatch.\nExpected:\n${expected}\nActual:\n${actual}`)
  }
  return { ok: true }
}

export function expectedWordFrequency(filePath: string, topN: number): string {
  const buf = fs.readFileSync(filePath)
  const counts = new Map<string, number>()
  let total = 0
  let start = -1

  const flush = (end: number) => {
    if (start < 0) return
    let word = ''
    for (let i = start; i < end; i++) {
      let c = buf[i]!
      if (c >= 65 && c <= 90) c += 32
      word += String.fromCharCode(c)
    }
    counts.set(word, (counts.get(word) ?? 0) + 1)
    total++
    start = -1
  }

  for (let i = 0; i < buf.length; i++) {
    const b = buf[i]!
    const isLetter = (b >= 65 && b <= 90) || (b >= 97 && b <= 122)
    if (isLetter) {
      if (start < 0) start = i
    } else {
      flush(i)
    }
  }
  flush(buf.length)

  const entries = [...counts.entries()].sort((a, b) => {
    if (b[1] !== a[1]) return b[1] - a[1]
    return a[0] < b[0] ? -1 : a[0] > b[0] ? 1 : 0
  })

  const lines = entries.slice(0, topN).map(([w, c]) => `${w} ${c}`)
  lines.push(`total ${total} unique ${counts.size}`)
  return lines.join('\n')
}

export function validateWordFrequency(filePath: string, topN: number, stdout: string): ValidationResult {
  const expected = expectedWordFrequency(filePath, topN)
  const actual = stdout.trim().replace(/\r\n/g, '\n')
  if (actual !== expected) {
    return fail(`Word frequency mismatch.\nExpected:\n${expected}\nActual:\n${actual}`)
  }
  return { ok: true }
}

const matrixRefCache = new Map<string, { size: number; trace: number; sum: number; corners: [number, number, number] }>()

export function expectedMatrixSummary(filePath: string) {
  const cached = matrixRefCache.get(filePath)
  if (cached) return cached

  const tokens = fs.readFileSync(filePath, 'utf8').trim().split(/\s+/)
  const n = Number(tokens[0])
  const count = n * n
  const a = new Float64Array(count)
  const b = new Float64Array(count)
  for (let i = 0; i < count; i++) a[i] = Number(tokens[1 + i])
  for (let i = 0; i < count; i++) b[i] = Number(tokens[1 + count + i])

  const c = new Float64Array(count)
  for (let i = 0; i < n; i++) {
    const iRow = i * n
    for (let k = 0; k < n; k++) {
      const aik = a[iRow + k]!
      const kRow = k * n
      for (let j = 0; j < n; j++) {
        c[iRow + j] += aik * b[kRow + j]!
      }
    }
  }

  let trace = 0
  let sum = 0
  for (let i = 0; i < n; i++) trace += c[i * n + i]!
  for (let i = 0; i < count; i++) sum += c[i]!
  const mid = Math.floor(n / 2)
  const summary = {
    size: n,
    trace,
    sum,
    corners: [c[0]!, c[mid * n + mid]!, c[count - 1]!] as [number, number, number],
  }
  matrixRefCache.set(filePath, summary)
  return summary
}

export function validateMatrixMultiplication(filePath: string, stdout: string): ValidationResult {
  const ref = expectedMatrixSummary(filePath)
  const lines = stdout.trim().replace(/\r\n/g, '\n').split('\n')
  if (lines.length !== 4) {
    return fail(`Expected 4 output lines for matrix multiplication, got ${lines.length}: ${JSON.stringify(lines)}`)
  }
  const mSize = /^size\s+(\d+)$/.exec(lines[0]!)
  const mTrace = /^trace\s+(-?\d+\.\d+)$/.exec(lines[1]!)
  const mSum = /^sum\s+(-?\d+\.\d+)$/.exec(lines[2]!)
  const mCorners = /^corners\s+(-?\d+\.\d+)\s+(-?\d+\.\d+)\s+(-?\d+\.\d+)$/.exec(lines[3]!)
  if (!mSize || !mTrace || !mSum || !mCorners) {
    return fail(`Malformed matrix output:\n${lines.join('\n')}`)
  }
  if (Number(mSize[1]) !== ref.size) return fail(`Size mismatch: expected ${ref.size}, got ${mSize[1]}`)

  const tol = 1e-4
  const checkNum = (label: string, actual: number, expected: number): string | null => {
    const diff = Math.abs(actual - expected)
    return diff <= tol ? null : `${label} diff ${diff} > ${tol} (actual=${actual}, expected=${expected})`
  }
  const checks = [
    checkNum('trace', Number(mTrace[1]), ref.trace),
    checkNum('sum', Number(mSum[1]), ref.sum),
    checkNum('c00', Number(mCorners[1]), ref.corners[0]),
    checkNum('cmid', Number(mCorners[2]), ref.corners[1]),
    checkNum('clast', Number(mCorners[3]), ref.corners[2]),
  ].filter(Boolean)

  if (checks.length > 0) return fail(`Matrix numerical check failed: ${checks.join('; ')}`)
  return { ok: true }
}

type RefExpr =
  | { kind: 'num'; value: number }
  | { kind: 'var'; name: string }
  | { kind: 'neg'; expr: RefExpr }
  | { kind: 'bin'; op: '+' | '-' | '*' | '/'; left: RefExpr; right: RefExpr }
  | { kind: 'let'; name: string; value: RefExpr; body: RefExpr }
  | { kind: 'call'; name: string; args: RefExpr[] }

class RefEvalError extends Error {
  code: string
  constructor(code: string) {
    super(code)
    this.code = code
  }
}

function tokenizeSexp(line: string): string[] {
  const tokens: string[] = []
  let i = 0
  while (i < line.length) {
    const ch = line[i]!
    if (/\s/.test(ch)) {
      i++
      continue
    }
    if (ch === '(' || ch === ')') {
      tokens.push(ch)
      i++
      continue
    }
    let j = i
    while (j < line.length && !/\s/.test(line[j]!) && line[j] !== '(' && line[j] !== ')') j++
    tokens.push(line.slice(i, j))
    i = j
  }
  return tokens
}

function isIdent(token: string): boolean {
  return /^[A-Za-z_][A-Za-z0-9_]*$/.test(token)
}

function isNumberToken(token: string): boolean {
  return /^-?\d+(?:\.\d+)?$/.test(token)
}

function parseSexpLine(line: string): RefExpr {
  const tokens = tokenizeSexp(line)
  let pos = 0

  const parseExpr = (): RefExpr => {
    if (pos >= tokens.length) throw new RefEvalError('syntax_error')
    const tok = tokens[pos++]!
    if (tok === ')') throw new RefEvalError('syntax_error')
    if (tok !== '(') {
      if (isNumberToken(tok)) return { kind: 'num', value: Number(tok) }
      if (isIdent(tok)) return { kind: 'var', name: tok }
      throw new RefEvalError('syntax_error')
    }

    if (pos >= tokens.length || tokens[pos] === ')') throw new RefEvalError('syntax_error')
    const head = tokens[pos++]!

    if (head === 'let') {
      if (pos >= tokens.length) throw new RefEvalError('syntax_error')
      const name = tokens[pos++]!
      if (!isIdent(name)) throw new RefEvalError('syntax_error')
      const value = parseExpr()
      const body = parseExpr()
      if (pos >= tokens.length || tokens[pos++] !== ')') throw new RefEvalError('syntax_error')
      return { kind: 'let', name, value, body }
    }

    if (head === 'call') {
      if (pos >= tokens.length) throw new RefEvalError('syntax_error')
      const name = tokens[pos++]!
      if (!isIdent(name)) throw new RefEvalError('syntax_error')
      const args: RefExpr[] = []
      while (pos < tokens.length && tokens[pos] !== ')') args.push(parseExpr())
      if (pos >= tokens.length || tokens[pos++] !== ')') throw new RefEvalError('syntax_error')
      return { kind: 'call', name, args }
    }

    if (head === 'neg' || head === '+' || head === '-' || head === '*' || head === '/') {
      const args: RefExpr[] = []
      while (pos < tokens.length && tokens[pos] !== ')') args.push(parseExpr())
      if (pos >= tokens.length || tokens[pos++] !== ')') throw new RefEvalError('syntax_error')
      if (head === 'neg') {
        if (args.length !== 1) throw new RefEvalError('arity_mismatch')
        return { kind: 'neg', expr: args[0]! }
      }
      if (args.length !== 2) throw new RefEvalError('arity_mismatch')
      return { kind: 'bin', op: head, left: args[0]!, right: args[1]! }
    }

    throw new RefEvalError('syntax_error')
  }

  const expr = parseExpr()
  if (pos !== tokens.length) throw new RefEvalError('syntax_error')
  return expr
}

function evalRefExpr(expr: RefExpr, env: Map<string, number>): number {
  switch (expr.kind) {
    case 'num':
      return expr.value
    case 'var': {
      const found = env.get(expr.name)
      if (found === undefined) throw new RefEvalError('unbound_variable')
      return found
    }
    case 'neg':
      return -evalRefExpr(expr.expr, env)
    case 'bin': {
      const l = evalRefExpr(expr.left, env)
      const r = evalRefExpr(expr.right, env)
      let out: number
      if (expr.op === '+') out = l + r
      else if (expr.op === '-') out = l - r
      else if (expr.op === '*') out = l * r
      else {
        if (r === 0) throw new RefEvalError('division_by_zero')
        out = l / r
      }
      if (!Number.isFinite(out)) throw new RefEvalError('division_by_zero')
      return out
    }
    case 'let': {
      const value = evalRefExpr(expr.value, env)
      const child = new Map(env)
      child.set(expr.name, value)
      return evalRefExpr(expr.body, child)
    }
    case 'call': {
      const arities: Record<string, number> = { abs: 1, min: 2, max: 2, pow: 2, clamp: 3 }
      const expectedArity = arities[expr.name]
      if (expectedArity === undefined) throw new RefEvalError('unknown_function')
      if (expr.args.length !== expectedArity) throw new RefEvalError('arity_mismatch')
      const vals = expr.args.map(arg => evalRefExpr(arg, env))
      let out: number
      if (expr.name === 'abs') out = Math.abs(vals[0]!)
      else if (expr.name === 'min') out = Math.min(vals[0]!, vals[1]!)
      else if (expr.name === 'max') out = Math.max(vals[0]!, vals[1]!)
      else if (expr.name === 'pow') out = Math.pow(vals[0]!, vals[1]!)
      else out = Math.min(Math.max(vals[0]!, vals[1]!), vals[2]!)
      if (!Number.isFinite(out)) throw new RefEvalError('division_by_zero')
      return out
    }
  }
}

export function expectedExpressionLines(filePath: string): string[] {
  const rawLines = fs.readFileSync(filePath, 'utf8').split(/\r?\n/)
  const out: string[] = []
  for (const raw of rawLines) {
    const line = raw.trim()
    if (!line || line.startsWith('#')) continue
    try {
      const expr = parseSexpLine(line)
      const val = evalRefExpr(expr, new Map())
      const normalized = Math.abs(val) < 1e-12 ? 0 : val
      out.push(`ok ${normalized.toFixed(6)}`)
    } catch (error) {
      if (error instanceof RefEvalError) out.push(`error ${error.code}`)
      else out.push('error syntax_error')
    }
  }
  return out
}

export function validateExpressionEvaluator(filePath: string, stdout: string): ValidationResult {
  const expected = expectedExpressionLines(filePath)
  const actual = stdout.trim().replace(/\r\n/g, '\n').split('\n')
  if (actual.length !== expected.length) {
    return fail(`Expected ${expected.length} lines, got ${actual.length}`)
  }
  for (let i = 0; i < expected.length; i++) {
    const exp = expected[i]!
    const act = actual[i]!
    if (exp.startsWith('error ')) {
      if (act !== exp) return fail(`Line ${i + 1}: expected "${exp}", got "${act}"`)
    } else {
      const mExp = /^ok\s+(-?\d+\.\d+)$/.exec(exp)!
      const mAct = /^ok\s+(-?\d+\.\d+)$/.exec(act)
      if (!mAct) return fail(`Line ${i + 1}: expected "${exp}", got "${act}"`)
      if (Math.abs(Number(mAct[1]) - Number(mExp[1])) > 1e-5) {
        return fail(`Line ${i + 1}: expected ${mExp[1]}, got ${mAct[1]}`)
      }
    }
  }
  return { ok: true }
}

export function validateConcurrentTasks(
  specs: readonly JobSpec[],
  concurrency: number,
  stdout: string,
  metrics: ServerMetrics,
): ValidationResult {
  const sorted = [...specs].sort((a, b) => (a.id < b.id ? -1 : a.id > b.id ? 1 : 0))
  const expectedLines: string[] = []
  let okCount = 0
  let failCount = 0
  let checksum = 0

  for (const spec of sorted) {
    if (spec.delayMs > spec.timeoutMs + 50) {
      expectedLines.push(`${spec.id} timeout`)
      failCount++
    } else if (spec.status !== 200) {
      expectedLines.push(`${spec.id} http_error ${spec.status}`)
      failCount++
    } else {
      expectedLines.push(`${spec.id} ok ${spec.value}`)
      okCount++
      checksum += spec.value
    }
  }
  expectedLines.push(`completed ${okCount} failed ${failCount} checksum ${checksum}`)

  const actual = stdout.trim().replace(/\r\n/g, '\n')
  const expected = expectedLines.join('\n')
  if (actual !== expected) {
    return fail(`Concurrent tasks output mismatch.\nExpected:\n${expected}\nActual:\n${actual}`)
  }

  if (metrics.maxInFlight > concurrency) {
    return fail(`Concurrency limit exceeded: observed maxInFlight=${metrics.maxInFlight} > limit=${concurrency}`)
  }
  if (specs.length >= 4 && concurrency >= 2 && metrics.maxInFlight < 2) {
    return fail(`Expected concurrent execution (maxInFlight >= 2), observed maxInFlight=${metrics.maxInFlight}`)
  }
  return { ok: true }
}

function parsePnmHeader(buf: Buffer, expectedMagic: 'P5' | 'P6'): { width: number; height: number; dataOffset: number } {
  let i = 0
  const tokens: string[] = []
  while (tokens.length < 4 && i < buf.length) {
    while (i < buf.length && (buf[i] === 32 || buf[i] === 9 || buf[i] === 10 || buf[i] === 13)) i++
    if (i < buf.length && buf[i] === 35) {
      while (i < buf.length && buf[i] !== 10) i++
      continue
    }
    const start = i
    while (i < buf.length && buf[i] !== 32 && buf[i] !== 9 && buf[i] !== 10 && buf[i] !== 13 && buf[i] !== 35) i++
    if (i > start) tokens.push(buf.subarray(start, i).toString('ascii'))
  }
  if (tokens.length < 4 || tokens[0] !== expectedMagic) {
    throw new Error(`Invalid ${expectedMagic} header: ${tokens.join(' ')}`)
  }
  const width = Number(tokens[1])
  const height = Number(tokens[2])
  const maxVal = Number(tokens[3])
  if (maxVal !== 255) throw new Error(`Unsupported maxval ${maxVal}`)
  // Skip the single mandatory whitespace byte after maxval
  const dataOffset = i + 1
  return { width, height, dataOffset }
}

const imageRefCache = new Map<string, Uint8Array>()

export function expectedImagePixels(inputPpmPath: string, outW: number, outH: number): Uint8Array {
  const key = `${inputPpmPath}:${outW}x${outH}`
  const cached = imageRefCache.get(key)
  if (cached) return cached

  const raw = fs.readFileSync(inputPpmPath)
  const { width: inW, height: inH, dataOffset } = parsePnmHeader(raw, 'P6')
  const gray = new Float64Array(inW * inH)
  for (let i = 0; i < inW * inH; i++) {
    const p = dataOffset + i * 3
    gray[i] = 0.299 * raw[p]! + 0.587 * raw[p + 1]! + 0.114 * raw[p + 2]!
  }

  const resized = new Float64Array(outW * outH)
  for (let dy = 0; dy < outH; dy++) {
    const sy = outH > 1 ? (dy * (inH - 1)) / (outH - 1) : 0
    const y0 = Math.floor(sy)
    const y1 = Math.min(y0 + 1, inH - 1)
    const fy = sy - y0
    for (let dx = 0; dx < outW; dx++) {
      const sx = outW > 1 ? (dx * (inW - 1)) / (outW - 1) : 0
      const x0 = Math.floor(sx)
      const x1 = Math.min(x0 + 1, inW - 1)
      const fx = sx - x0
      const v00 = gray[y0 * inW + x0]!
      const v10 = gray[y0 * inW + x1]!
      const v01 = gray[y1 * inW + x0]!
      const v11 = gray[y1 * inW + x1]!
      resized[dy * outW + dx] =
        (1 - fx) * (1 - fy) * v00 +
        fx * (1 - fy) * v10 +
        (1 - fx) * fy * v01 +
        fx * fy * v11
    }
  }

  const weights = [1, 4, 6, 4, 1]
  const blurred = new Float64Array(outW * outH)
  const clamp = (v: number, lo: number, hi: number) => (v < lo ? lo : v > hi ? hi : v)
  for (let y = 0; y < outH; y++) {
    for (let x = 0; x < outW; x++) {
      let acc = 0
      for (let ky = -2; ky <= 2; ky++) {
        const sy = clamp(y + ky, 0, outH - 1)
        const wy = weights[ky + 2]!
        for (let kx = -2; kx <= 2; kx++) {
          const sx = clamp(x + kx, 0, outW - 1)
          acc += resized[sy * outW + sx]! * wy * weights[kx + 2]!
        }
      }
      blurred[y * outW + x] = acc / 256
    }
  }

  const edges = new Float64Array(outW * outH)
  let minV = Infinity
  let maxV = -Infinity
  for (let y = 0; y < outH; y++) {
    const ym1 = clamp(y - 1, 0, outH - 1)
    const yp1 = clamp(y + 1, 0, outH - 1)
    for (let x = 0; x < outW; x++) {
      const xm1 = clamp(x - 1, 0, outW - 1)
      const xp1 = clamp(x + 1, 0, outW - 1)
      const gx =
        -blurred[ym1 * outW + xm1]! + blurred[ym1 * outW + xp1]! -
        2 * blurred[y * outW + xm1]! + 2 * blurred[y * outW + xp1]! -
        blurred[yp1 * outW + xm1]! + blurred[yp1 * outW + xp1]!
      const gy =
        -blurred[ym1 * outW + xm1]! - 2 * blurred[ym1 * outW + x]! - blurred[ym1 * outW + xp1]! +
        blurred[yp1 * outW + xm1]! + 2 * blurred[yp1 * outW + x]! + blurred[yp1 * outW + xp1]!
      const mag = Math.hypot(gx, gy)
      edges[y * outW + x] = mag
      if (mag < minV) minV = mag
      if (mag > maxV) maxV = mag
    }
  }

  const out = new Uint8Array(outW * outH)
  const span = maxV - minV
  if (span >= 1e-12) {
    for (let i = 0; i < out.length; i++) {
      const scaled = Math.floor(((edges[i]! - minV) * 255) / span + 0.5)
      out[i] = clamp(scaled, 0, 255)
    }
  }
  imageRefCache.set(key, out)
  return out
}

export function validateImageProcessing(
  inputPpmPath: string,
  outputPgmPath: string,
  outW: number,
  outH: number,
  stdout: string,
): ValidationResult {
  if (!fs.existsSync(outputPgmPath)) {
    return fail(`Output PGM file was not written at ${outputPgmPath}`)
  }
  const actualBuf = fs.readFileSync(outputPgmPath)
  let header: { width: number; height: number; dataOffset: number }
  try {
    header = parsePnmHeader(actualBuf, 'P5')
  } catch (error) {
    return fail(`Invalid output PGM: ${(error as Error).message}`)
  }
  if (header.width !== outW || header.height !== outH) {
    return fail(`PGM dimensions mismatch: expected ${outW}x${outH}, got ${header.width}x${header.height}`)
  }
  const pixelCount = outW * outH
  if (actualBuf.length - header.dataOffset !== pixelCount) {
    return fail(`PGM payload length mismatch: expected ${pixelCount}, got ${actualBuf.length - header.dataOffset}`)
  }

  const ref = expectedImagePixels(inputPpmPath, outW, outH)
  let maxDiff = 0
  let actualMin = 255
  let actualMax = 0
  let actualSum = 0
  for (let i = 0; i < pixelCount; i++) {
    const px = actualBuf[header.dataOffset + i]!
    const diff = Math.abs(px - ref[i]!)
    if (diff > maxDiff) maxDiff = diff
    if (px < actualMin) actualMin = px
    if (px > actualMax) actualMax = px
    actualSum += px
  }
  if (maxDiff > 1) {
    return fail(`Output image pixel mismatch: maxDiff=${maxDiff} > 1`)
  }

  const line = stdout.trim()
  const match = /^dimensions\s+(\d+)x(\d+)\s+min\s+(\d+)\s+max\s+(\d+)\s+mean\s+(\d+\.\d+)\s+sum\s+(\d+)$/.exec(line)
  if (!match) {
    return fail(`Malformed image stdout: "${line}"`)
  }
  const reportedMean = Number(match[5])
  const expectedMean = actualSum / pixelCount
  if (
    Number(match[1]) !== outW ||
    Number(match[2]) !== outH ||
    Number(match[3]) !== actualMin ||
    Number(match[4]) !== actualMax ||
    Number(match[6]) !== actualSum ||
    Math.abs(reportedMean - expectedMean) > 1e-3
  ) {
    return fail(`Stdout stats do not match saved PGM pixels: got "${line}", expected min=${actualMin} max=${actualMax} mean=${expectedMean.toFixed(4)} sum=${actualSum}`)
  }

  return { ok: true }
}
