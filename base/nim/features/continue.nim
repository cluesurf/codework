proc sumPositive(items: openArray[int]): int =
  for item in items:
    if item < 0:
      continue
    result += item

echo sumPositive([3, -1, 4, -2, 5])
echo sumPositive([-5, -1])
