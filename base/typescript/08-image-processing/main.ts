import fs from 'node:fs'

function clamp(value: number, lo: number, hi: number): number {
  return value < lo ? lo : value > hi ? hi : value
}

function parseP6Header(buffer: Buffer): { width: number; height: number; offset: number } {
  let index = 0
  const tokens: string[] = []
  while (tokens.length < 4 && index < buffer.length) {
    while (index < buffer.length && (buffer[index] === 32 || buffer[index] === 9 || buffer[index] === 10 || buffer[index] === 13)) {
      index++
    }
    if (index < buffer.length && buffer[index] === 35) {
      while (index < buffer.length && buffer[index] !== 10) index++
      continue
    }
    const start = index
    while (
      index < buffer.length &&
      buffer[index] !== 32 &&
      buffer[index] !== 9 &&
      buffer[index] !== 10 &&
      buffer[index] !== 13 &&
      buffer[index] !== 35
    ) {
      index++
    }
    if (index > start) tokens.push(buffer.subarray(start, index).toString('ascii'))
  }
  if (tokens.length < 4 || tokens[0] !== 'P6' || Number(tokens[3]) !== 255) {
    throw new Error('Expected binary P6 PPM with maxval 255')
  }
  return { width: Number(tokens[1]), height: Number(tokens[2]), offset: index + 1 }
}

const inputPath = process.argv[2]
const outputPath = process.argv[3]
const outWidth = Number(process.argv[4])
const outHeight = Number(process.argv[5])

if (!inputPath || !outputPath || !outWidth || !outHeight) {
  console.error('Usage: main.ts <input_ppm> <output_pgm> <out_width> <out_height> [workers]')
  process.exit(1)
}

const raw = fs.readFileSync(inputPath)
const { width: inWidth, height: inHeight, offset } = parseP6Header(raw)

const gray = new Float64Array(inWidth * inHeight)
for (let i = 0; i < inWidth * inHeight; i++) {
  const p = offset + i * 3
  gray[i] = 0.299 * raw[p]! + 0.587 * raw[p + 1]! + 0.114 * raw[p + 2]!
}

const resized = new Float64Array(outWidth * outHeight)
for (let dy = 0; dy < outHeight; dy++) {
  const sy = outHeight > 1 ? (dy * (inHeight - 1)) / (outHeight - 1) : 0
  const y0 = Math.floor(sy)
  const y1 = Math.min(y0 + 1, inHeight - 1)
  const fy = sy - y0
  for (let dx = 0; dx < outWidth; dx++) {
    const sx = outWidth > 1 ? (dx * (inWidth - 1)) / (outWidth - 1) : 0
    const x0 = Math.floor(sx)
    const x1 = Math.min(x0 + 1, inWidth - 1)
    const fx = sx - x0
    resized[dy * outWidth + dx] =
      (1 - fx) * (1 - fy) * gray[y0 * inWidth + x0]! +
      fx * (1 - fy) * gray[y0 * inWidth + x1]! +
      (1 - fx) * fy * gray[y1 * inWidth + x0]! +
      fx * fy * gray[y1 * inWidth + x1]!
  }
}

const weights = [1, 4, 6, 4, 1]
const blurred = new Float64Array(outWidth * outHeight)
for (let y = 0; y < outHeight; y++) {
  for (let x = 0; x < outWidth; x++) {
    let acc = 0
    for (let ky = -2; ky <= 2; ky++) {
      const sy = clamp(y + ky, 0, outHeight - 1)
      const wy = weights[ky + 2]!
      for (let kx = -2; kx <= 2; kx++) {
        const sx = clamp(x + kx, 0, outWidth - 1)
        acc += resized[sy * outWidth + sx]! * wy * weights[kx + 2]!
      }
    }
    blurred[y * outWidth + x] = acc / 256
  }
}

const edges = new Float64Array(outWidth * outHeight)
let minValue = Infinity
let maxValue = -Infinity
for (let y = 0; y < outHeight; y++) {
  const ym1 = clamp(y - 1, 0, outHeight - 1)
  const yp1 = clamp(y + 1, 0, outHeight - 1)
  for (let x = 0; x < outWidth; x++) {
    const xm1 = clamp(x - 1, 0, outWidth - 1)
    const xp1 = clamp(x + 1, 0, outWidth - 1)
    const gx =
      -blurred[ym1 * outWidth + xm1]! + blurred[ym1 * outWidth + xp1]! -
      2 * blurred[y * outWidth + xm1]! + 2 * blurred[y * outWidth + xp1]! -
      blurred[yp1 * outWidth + xm1]! + blurred[yp1 * outWidth + xp1]!
    const gy =
      -blurred[ym1 * outWidth + xm1]! - 2 * blurred[ym1 * outWidth + x]! - blurred[ym1 * outWidth + xp1]! +
      blurred[yp1 * outWidth + xm1]! + 2 * blurred[yp1 * outWidth + x]! + blurred[yp1 * outWidth + xp1]!
    const magnitude = Math.hypot(gx, gy)
    edges[y * outWidth + x] = magnitude
    if (magnitude < minValue) minValue = magnitude
    if (magnitude > maxValue) maxValue = magnitude
  }
}

const pixels = Buffer.alloc(outWidth * outHeight)
const span = maxValue - minValue
let minByte = 255
let maxByte = 0
let sum = 0

for (let i = 0; i < pixels.length; i++) {
  const value =
    span < 1e-12 ? 0 : clamp(Math.floor(((edges[i]! - minValue) * 255) / span + 0.5), 0, 255)
  pixels[i] = value
  if (value < minByte) minByte = value
  if (value > maxByte) maxByte = value
  sum += value
}

const header = Buffer.from(`P5\n${outWidth} ${outHeight}\n255\n`, 'ascii')
fs.writeFileSync(outputPath, Buffer.concat([header, pixels]))

const mean = sum / pixels.length
console.log(`dimensions ${outWidth}x${outHeight} min ${minByte} max ${maxByte} mean ${mean.toFixed(4)} sum ${sum}`)
