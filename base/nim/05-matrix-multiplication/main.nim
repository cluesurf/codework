import std/[os, parseutils, strutils]

proc main() =
  if paramCount() < 1:
    stderr.writeLine("Usage: main <input_file>")
    quit(1)

  let content = readFile(paramStr(1))
  let contentLen = content.len
  var pos = 0

  template skipWs() =
    while pos < contentLen and content[pos] in {' ', '\t', '\n', '\r'}:
      inc pos

  skipWs()
  var n = 0
  let nChars = parseInt(content, n, pos)
  if nChars == 0 or n < 1:
    stderr.writeLine("Invalid matrix size")
    quit(1)
  pos += nChars

  let count = n * n
  var a = newSeq[float64](count)
  var b = newSeq[float64](count)

  for i in 0 ..< count:
    skipWs()
    var v = 0.0
    let cLen = parseFloat(content, v, pos)
    if cLen == 0:
      stderr.writeLine("Unexpected end of matrix A")
      quit(1)
    a[i] = v
    pos += cLen

  for i in 0 ..< count:
    skipWs()
    var v = 0.0
    let cLen = parseFloat(content, v, pos)
    if cLen == 0:
      stderr.writeLine("Unexpected end of matrix B")
      quit(1)
    b[i] = v
    pos += cLen

  var c = newSeq[float64](count)
  for i in 0 ..< n:
    let iRow = i * n
    for k in 0 ..< n:
      let aik = a[iRow + k]
      if aik != 0.0:
        let kRow = k * n
        for j in 0 ..< n:
          c[iRow + j] += aik * b[kRow + j]

  var trace = 0.0
  for i in 0 ..< n:
    trace += c[i * n + i]

  var total = 0.0
  for v in c:
    total += v

  let mid = n div 2
  echo "size " & $n
  echo "trace " & formatFloat(trace, ffDecimal, 6)
  echo "sum " & formatFloat(total, ffDecimal, 6)
  echo "corners " &
    formatFloat(c[0], ffDecimal, 6) & " " &
    formatFloat(c[mid * n + mid], ffDecimal, 6) & " " &
    formatFloat(c[count - 1], ffDecimal, 6)

main()
