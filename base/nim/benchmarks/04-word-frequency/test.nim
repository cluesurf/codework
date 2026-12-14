import std/[os, strutils]
import ./code

proc main() =
  if paramCount() < 1:
    stderr.writeLine("Usage: test <input_file> [top_n]")
    quit(1)

  let filePath = paramStr(1)
  let topN = if paramCount() >= 2: max(0, parseInt(paramStr(2))) else: 10

  let data = readFile(filePath)
  let (topEntries, total, unique) = countWordFrequencies(data, topN)

  var outBuf = newStringOfCap(1024)
  for entry in topEntries:
    outBuf.add(entry[0])
    outBuf.add(' ')
    outBuf.add($entry[1])
    outBuf.add('\n')

  outBuf.add("total ")
  outBuf.add($total)
  outBuf.add(" unique ")
  outBuf.add($unique)
  outBuf.add('\n')
  stdout.write(outBuf)

main()
