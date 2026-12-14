proc sumSlice(slice: openArray[int]): int =
  for value in slice:
    result += value

let items = [10, 20, 30, 40, 50]
echo sumSlice(items.toOpenArray(1, 3))
