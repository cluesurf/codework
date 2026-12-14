  PROGRAM
  MAP
SwapValues PROCEDURE(*LONG leftVal, *LONG rightVal)
  END
alpha LONG(10)
beta  LONG(25)

  CODE
  SwapValues(alpha, beta)
  MESSAGE('alpha=' & alpha & ' beta=' & beta)

SwapValues PROCEDURE(*LONG leftVal, *LONG rightVal)
tmp LONG
  CODE
  tmp = leftVal
  leftVal = rightVal
  rightVal = tmp
