# Compile with: nim c --mm:arc memory_safety.nim
proc sumSlice(values: openArray[int]): int =
  for value in values:
    result += value

proc demo(): (int, int) =
  var items = @[2, 4, 6]
  let total = sumSlice(items)
  items.add(8)
  (total, items.len)

echo demo()
