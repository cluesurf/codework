import std/[algorithm, tables]

proc countWordFrequencies*(data: string, topN: int): tuple[topEntries: seq[(string, int64)], total: int64, unique: int] =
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

  let showCount = min(max(0, topN), entries.len)
  (entries[0 ..< showCount], total, counts.len)
