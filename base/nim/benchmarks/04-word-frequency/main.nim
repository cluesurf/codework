import std/[algorithm, os, strutils, tables]

proc main() =
  if paramCount() < 1:
    stderr.writeLine("Usage: main <input_file> [top_n]")
    quit(1)

  let filePath = paramStr(1)
  let topN = if paramCount() >= 2: max(0, parseInt(paramStr(2))) else: 10

  let data = readFile(filePath)
  var counts = initTable[string, int64]()
  var word = newStringOfCap(64)
  var total: int64 = 0

  for ch in data:
    if ch in {'a'..'z'}:
      word.add(ch)
    elif ch in {'A'..'Z'}:
      word.add(chr(ord(ch) + 32))
    elif word.len > 0:
      counts.mgetOrPut(word, 0) += 1
      inc total
      word.setLen(0)

  if word.len > 0:
    counts.mgetOrPut(word, 0) += 1
    inc total

  var entries = newSeqOfCap[(string, int64)](counts.len)
  for k, v in counts:
    entries.add((k, v))

  entries.sort do (a, b: (string, int64)) -> int:
    result = cmp(b[1], a[1])
    if result == 0:
      result = cmp(a[0], b[0])

  var outBuf = newStringOfCap(1024)
  let showCount = min(topN, entries.len)
  for i in 0 ..< showCount:
    outBuf.add(entries[i][0])
    outBuf.add(' ')
    outBuf.add($entries[i][1])
    outBuf.add('\n')

  outBuf.add("total ")
  outBuf.add($total)
  outBuf.add(" unique ")
  outBuf.add($counts.len)
  outBuf.add('\n')
  stdout.write(outBuf)

main()
