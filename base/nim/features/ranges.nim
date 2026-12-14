proc sumEvenRange(start, stop, step: int): int =
  for n in countup(start, stop, step):
    result += n

echo sumEvenRange(2, 10, 2)
