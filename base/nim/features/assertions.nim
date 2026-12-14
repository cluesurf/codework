proc positiveRatio(numerator, denominator: int): int =
  assert denominator > 0, "denominator must be positive"
  numerator div denominator

echo positiveRatio(10, 2)
