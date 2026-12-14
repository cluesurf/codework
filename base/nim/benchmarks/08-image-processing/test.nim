import std/[os, strutils]
import ./code

proc main() =
  if paramCount() < 4:
    stderr.writeLine("Usage: test <input_ppm> <output_pgm> <out_width> <out_height> [workers]")
    quit(1)

  let inputPath = paramStr(1)
  let outputPath = paramStr(2)
  let outW = parseInt(paramStr(3))
  let outH = parseInt(paramStr(4))
  if outW <= 0 or outH <= 0:
    stderr.writeLine("Invalid output dimensions")
    quit(1)
  let workers = if paramCount() >= 5: max(1, parseInt(paramStr(5))) else: 1

  let raw = readFile(inputPath)
  let res = processImage(raw, outW, outH, workers)
  writeFile(outputPath, res.pgmData)

  echo "dimensions " & $res.width & "x" & $res.height &
    " min " & $res.minByte &
    " max " & $res.maxByte &
    " mean " & formatFloat(res.mean, ffDecimal, 4) &
    " sum " & $res.sum

main()
