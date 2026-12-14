import std/[math, os, strutils]

type
  StageKind = enum
    skResize, skBlur, skSobel

  StageArg = object
    kind: StageKind
    inBuf: ptr UncheckedArray[float64]
    outBuf: ptr UncheckedArray[float64]
    inW: int
    inH: int
    outW: int
    outH: int
    yStart: int
    yEnd: int
    extrema: ptr tuple[minV, maxV: float64]

proc clampInt(v, lo, hi: int): int {.inline.} =
  if v < lo: lo
  elif v > hi: hi
  else: v

proc parseP6Header(buf: string): tuple[width, height, offset: int] =
  let n = buf.len
  var i = 0
  var tokens: seq[string] = @[]

  while tokens.len < 4 and i < n:
    while i < n and buf[i] in {' ', '\t', '\n', '\r'}:
      inc i
    if i < n and buf[i] == '#':
      while i < n and buf[i] != '\n':
        inc i
      continue
    let start = i
    while i < n and buf[i] notin {' ', '\t', '\n', '\r', '#'}:
      inc i
    if i > start:
      tokens.add(buf[start ..< i])

  if tokens.len < 4 or tokens[0] != "P6":
    stderr.writeLine("Invalid P6 PPM header")
    quit(1)

  let w = parseInt(tokens[1])
  let h = parseInt(tokens[2])
  let maxval = parseInt(tokens[3])
  if maxval != 255:
    stderr.writeLine("Unsupported maxval: " & $maxval)
    quit(1)

  (w, h, i + 1)

proc stageWorker(arg: StageArg) {.thread.} =
  let outW = arg.outW
  let outH = arg.outH
  case arg.kind
  of skResize:
    let inW = arg.inW
    let inH = arg.inH
    for dy in arg.yStart ..< arg.yEnd:
      let sy = if outH > 1: float64(dy) * float64(inH - 1) / float64(outH - 1) else: 0.0
      let y0 = int(floor(sy))
      let y1 = min(y0 + 1, inH - 1)
      let fy = sy - float64(y0)
      let omFy = 1.0 - fy
      let row0 = y0 * inW
      let row1 = y1 * inW
      let dstRow = dy * outW
      for dx in 0 ..< outW:
        let sx = if outW > 1: float64(dx) * float64(inW - 1) / float64(outW - 1) else: 0.0
        let x0 = int(floor(sx))
        let x1 = min(x0 + 1, inW - 1)
        let fx = sx - float64(x0)
        let omFx = 1.0 - fx
        arg.outBuf[dstRow + dx] =
          omFx * omFy * arg.inBuf[row0 + x0] +
          fx * omFy * arg.inBuf[row0 + x1] +
          omFx * fy * arg.inBuf[row1 + x0] +
          fx * fy * arg.inBuf[row1 + x1]
  of skBlur:
    const weights = [1.0, 4.0, 6.0, 4.0, 1.0]
    const inv256 = 1.0 / 256.0
    let maxX = outW - 1
    let maxY = outH - 1
    for y in arg.yStart ..< arg.yEnd:
      let dstRow = y * outW
      for x in 0 ..< outW:
        var acc = 0.0
        for ky in -2 .. 2:
          let sy = clampInt(y + ky, 0, maxY) * outW
          let wy = weights[ky + 2]
          for kx in -2 .. 2:
            let sx = clampInt(x + kx, 0, maxX)
            acc += arg.inBuf[sy + sx] * wy * weights[kx + 2]
        arg.outBuf[dstRow + x] = acc * inv256
  of skSobel:
    let maxX = outW - 1
    let maxY = outH - 1
    var localMin = Inf
    var localMax = -Inf
    for y in arg.yStart ..< arg.yEnd:
      let ym1 = clampInt(y - 1, 0, maxY) * outW
      let y0 = y * outW
      let yp1 = clampInt(y + 1, 0, maxY) * outW
      for x in 0 ..< outW:
        let xm1 = clampInt(x - 1, 0, maxX)
        let xp1 = clampInt(x + 1, 0, maxX)
        let gx = -arg.inBuf[ym1 + xm1] + arg.inBuf[ym1 + xp1] -
          2.0 * arg.inBuf[y0 + xm1] + 2.0 * arg.inBuf[y0 + xp1] -
          arg.inBuf[yp1 + xm1] + arg.inBuf[yp1 + xp1]
        let gy = -arg.inBuf[ym1 + xm1] - 2.0 * arg.inBuf[ym1 + x] - arg.inBuf[ym1 + xp1] +
          arg.inBuf[yp1 + xm1] + 2.0 * arg.inBuf[yp1 + x] + arg.inBuf[yp1 + xp1]
        let mag = hypot(gx, gy)
        arg.outBuf[y0 + x] = mag
        if mag < localMin:
          localMin = mag
        if mag > localMax:
          localMax = mag
    arg.extrema[].minV = localMin
    arg.extrema[].maxV = localMax

proc runStage(args: seq[StageArg], threadCount: int) =
  if threadCount <= 1:
    stageWorker(args[0])
    return
  var threads = newSeq[Thread[StageArg]](threadCount)
  for i in 0 ..< threadCount:
    createThread(threads[i], stageWorker, args[i])
  for i in 0 ..< threadCount:
    joinThread(threads[i])

proc main() =
  if paramCount() < 4:
    stderr.writeLine("Usage: main <input_ppm> <output_pgm> <out_width> <out_height> [workers]")
    quit(1)

  let inputPath = paramStr(1)
  let outputPath = paramStr(2)
  let outW = parseInt(paramStr(3))
  let outH = parseInt(paramStr(4))
  let workers = if paramCount() >= 5: max(1, parseInt(paramStr(5))) else: 1

  let raw = readFile(inputPath)
  let (inW, inH, offset) = parseP6Header(raw)
  let inCount = inW * inH
  if raw.len < offset + inCount * 3:
    stderr.writeLine("Truncated P6 pixel payload")
    quit(1)

  var gray = newSeq[float64](inCount)
  for i in 0 ..< inCount:
    let p = offset + i * 3
    gray[i] = 0.299 * float64(ord(raw[p])) +
      0.587 * float64(ord(raw[p + 1])) +
      0.114 * float64(ord(raw[p + 2]))

  let outCount = outW * outH
  var resized = newSeq[float64](outCount)
  var blurred = newSeq[float64](outCount)
  var edges = newSeq[float64](outCount)

  let threadCount = max(1, min(workers, outH))
  let rowsPerChunk = (outH + threadCount - 1) div threadCount
  var extrema = newSeq[tuple[minV, maxV: float64]](threadCount)

  let grayPtr = cast[ptr UncheckedArray[float64]](addr gray[0])
  let resizedPtr = cast[ptr UncheckedArray[float64]](addr resized[0])
  let blurredPtr = cast[ptr UncheckedArray[float64]](addr blurred[0])
  let edgesPtr = cast[ptr UncheckedArray[float64]](addr edges[0])

  var resizeArgs = newSeq[StageArg](threadCount)
  var blurArgs = newSeq[StageArg](threadCount)
  var sobelArgs = newSeq[StageArg](threadCount)

  for t in 0 ..< threadCount:
    let yStart = t * rowsPerChunk
    let yEnd = min(outH, yStart + rowsPerChunk)
    resizeArgs[t] = StageArg(
      kind: skResize, inBuf: grayPtr, outBuf: resizedPtr,
      inW: inW, inH: inH, outW: outW, outH: outH,
      yStart: yStart, yEnd: yEnd, extrema: nil
    )
    blurArgs[t] = StageArg(
      kind: skBlur, inBuf: resizedPtr, outBuf: blurredPtr,
      inW: outW, inH: outH, outW: outW, outH: outH,
      yStart: yStart, yEnd: yEnd, extrema: nil
    )
    sobelArgs[t] = StageArg(
      kind: skSobel, inBuf: blurredPtr, outBuf: edgesPtr,
      inW: outW, inH: outH, outW: outW, outH: outH,
      yStart: yStart, yEnd: yEnd, extrema: addr extrema[t]
    )

  runStage(resizeArgs, threadCount)
  runStage(blurArgs, threadCount)
  runStage(sobelArgs, threadCount)

  var minV = Inf
  var maxV = -Inf
  for t in 0 ..< threadCount:
    if extrema[t].minV < minV:
      minV = extrema[t].minV
    if extrema[t].maxV > maxV:
      maxV = extrema[t].maxV

  let span = maxV - minV
  let header = "P5\n" & $outW & " " & $outH & "\n255\n"
  var outData = newString(header.len + outCount)
  for i in 0 ..< header.len:
    outData[i] = header[i]

  var minByte = 255
  var maxByte = 0
  var pixelSum: int64 = 0

  if span < 1e-12:
    minByte = 0
    maxByte = 0
    for i in 0 ..< outCount:
      outData[header.len + i] = '\0'
  else:
    let scale = 255.0 / span
    for i in 0 ..< outCount:
      let scaled = int(floor((edges[i] - minV) * scale + 0.5))
      let val = clampInt(scaled, 0, 255)
      outData[header.len + i] = chr(val)
      if val < minByte:
        minByte = val
      if val > maxByte:
        maxByte = val
      pixelSum += int64(val)

  writeFile(outputPath, outData)

  let mean = float64(pixelSum) / float64(outCount)
  echo "dimensions " & $outW & "x" & $outH &
    " min " & $minByte &
    " max " & $maxByte &
    " mean " & formatFloat(mean, ffDecimal, 4) &
    " sum " & $pixelSum

main()
