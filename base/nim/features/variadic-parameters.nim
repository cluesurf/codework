proc sumAll(values: varargs[int]): int =
  for value in values:
    result += value

echo sumAll(1, 2, 3, 4)
echo sumAll()
