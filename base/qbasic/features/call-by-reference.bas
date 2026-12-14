DECLARE SUB SwapValues (leftVal AS INTEGER, rightVal AS INTEGER)
DIM alpha AS INTEGER
DIM beta AS INTEGER
alpha = 10
beta = 25
CALL SwapValues(alpha, beta)
PRINT alpha; beta
END

SUB SwapValues (leftVal AS INTEGER, rightVal AS INTEGER)
  DIM hold AS INTEGER
  hold = leftVal
  leftVal = rightVal
  rightVal = hold
END SUB
