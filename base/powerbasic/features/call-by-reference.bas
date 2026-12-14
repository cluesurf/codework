#COMPILE EXE
#DIM ALL

SUB SwapValues(BYREF leftVal AS LONG, BYREF rightVal AS LONG)
  LOCAL tmp AS LONG
  tmp = leftVal
  leftVal = rightVal
  rightVal = tmp
END SUB

FUNCTION PBMAIN() AS LONG
  LOCAL alpha, beta AS LONG
  alpha = 10 : beta = 25
  SwapValues alpha, beta
  STDOUT "alpha=" & FORMAT$(alpha) & " beta=" & FORMAT$(beta)
END FUNCTION
