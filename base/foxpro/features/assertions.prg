SET ASSERTS ON
? positiveRatio(10, 4)  && 2.5

FUNCTION positiveRatio(numerator, denominator)
  ASSERT denominator > 0 MESSAGE "denominator must be positive"
  RETURN numerator / denominator
ENDFUNC
