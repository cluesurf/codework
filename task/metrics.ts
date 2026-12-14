/**
 * Source metrics and summary statistics for codework runs.
 */

import fs from 'node:fs'

export interface SourceMetrics {
  bytes: number
  lines: number
  nonEmptyLines: number
  lexicalTokens: number
}

export interface TimingStats {
  runs: number
  medianMs: number
  meanMs: number
  standardDeviationMs: number
  iqrMs: number
  minMs: number
  maxMs: number
  samplesMs: number[]
  peakRssKb: number | null
}

export function measureSource(filePaths: readonly string[]): SourceMetrics {
  let bytes = 0
  let lines = 0
  let nonEmptyLines = 0
  let lexicalTokens = 0

  for (const filePath of filePaths) {
    if (!fs.existsSync(filePath)) continue
    const content = fs.readFileSync(filePath, 'utf8')
    bytes += Buffer.byteLength(content, 'utf8')
    const split = content.split(/\r?\n/)
    lines += split.length
    for (const line of split) {
      if (line.trim().length > 0) nonEmptyLines++
    }
    const tokens = content.match(/[A-Za-z_][A-Za-z0-9_]*|\d+(?:\.\d+)?|[^\s\w]/g)
    lexicalTokens += tokens ? tokens.length : 0
  }

  return { bytes, lines, nonEmptyLines, lexicalTokens }
}

export function summarizeTimings(samplesMs: readonly number[], peakRssKb: number | null): TimingStats {
  const sorted = [...samplesMs].sort((a, b) => a - b)
  const n = sorted.length
  if (n === 0) {
    return {
      runs: 0,
      medianMs: 0,
      meanMs: 0,
      standardDeviationMs: 0,
      iqrMs: 0,
      minMs: 0,
      maxMs: 0,
      samplesMs: [],
      peakRssKb,
    }
  }
  const quantile = (p: number) => {
    const idx = (n - 1) * p
    const lo = Math.floor(idx)
    const hi = Math.ceil(idx)
    const frac = idx - lo
    return sorted[lo]! * (1 - frac) + sorted[hi]! * frac
  }
  const mean = sorted.reduce((acc, value) => acc + value, 0) / n
  const variance = sorted.reduce((acc, value) => acc + (value - mean) ** 2, 0) / n
  const standardDeviation = Math.sqrt(variance)
  return {
    runs: n,
    medianMs: Number(quantile(0.5).toFixed(3)),
    meanMs: Number(mean.toFixed(3)),
    standardDeviationMs: Number(standardDeviation.toFixed(3)),
    iqrMs: Number((quantile(0.75) - quantile(0.25)).toFixed(3)),
    minMs: Number(sorted[0]!.toFixed(3)),
    maxMs: Number(sorted[n - 1]!.toFixed(3)),
    samplesMs: sorted.map(value => Number(value.toFixed(3))),
    peakRssKb,
  }
}

export function parsePeakRssKb(stderr: string): number | null {
  // macOS `/usr/bin/time -l`: "<bytes>  maximum resident set size"
  const macMatch = /(\d+)\s+maximum resident set size/i.exec(stderr)
  if (macMatch) {
    return Math.round(Number(macMatch[1]) / 1024)
  }
  // GNU `/usr/bin/time -v`: "Maximum resident set size (kbytes): <kb>"
  const linuxMatch = /Maximum resident set size \(kbytes\):\s*(\d+)/i.exec(stderr)
  if (linuxMatch) {
    return Number(linuxMatch[1])
  }
  return null
}
