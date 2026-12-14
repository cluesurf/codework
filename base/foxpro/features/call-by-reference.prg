LOCAL alpha, beta
alpha = 10
beta = 25
swapValues(@alpha, @beta)
? alpha, beta  && 25, 10

PROCEDURE swapValues(left, right)
  LOCAL temp
  temp = left
  left = right
  right = temp
ENDPROC
