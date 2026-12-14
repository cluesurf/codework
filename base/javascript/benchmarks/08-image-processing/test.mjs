import fs from 'node:fs'
import { processImage } from './code.mjs'

const inputPath = process.argv[2]
const outputPath = process.argv[3]
const outWidth = Number(process.argv[4])
const outHeight = Number(process.argv[5])

if (!inputPath || !outputPath || !outWidth || !outHeight) {
  console.error('Usage: test.mjs <input_ppm> <output_pgm> <out_width> <out_height> [workers]')
  process.exit(1)
}

const raw = fs.readFileSync(inputPath)
const result = processImage(raw, outWidth, outHeight)

const header = Buffer.from(`P5\n${result.width} ${result.height}\n255\n`, 'ascii')
fs.writeFileSync(outputPath, Buffer.concat([header, result.pixels]))

console.log(
  `dimensions ${result.width}x${result.height} min ${result.minByte} max ${result.maxByte} mean ${result.mean.toFixed(4)} sum ${result.sum}`,
)
