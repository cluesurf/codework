proc swapValues(left, right: var int) =
  let temp = left
  left = right
  right = temp

var alpha = 10
var beta = 25
swapValues(alpha, beta)
echo alpha, " ", beta
