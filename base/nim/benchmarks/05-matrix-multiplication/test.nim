import std/[os, parseutils, strutils]
import ./code

proc main() =
  if paramCount() < 1:
    stderr.writeLine("Usage: test <input_file>")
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

  let summary = multiplyMatrices(n, a, b)
  echo "size " & $summary.size
  echo "trace " & formatFloat(summary.trace, ffDecimal, 6)
  echo "sum " & formatFloat(summary.total, ffDecimal, 6)
  echo "corners " &
    formatFloat(summary.first, ffDecimal, 6) & " " &
    formatFloat(summary.center, ffDecimal, 6) & " " &
    formatFloat(summary.last, ffDecimal, 6)

main()
