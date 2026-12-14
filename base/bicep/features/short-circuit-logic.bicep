func safeDivides(divisor int, dividend int) bool =>
  divisor != 0 && (dividend % divisor == 0)

var zeroCheck = safeDivides(0, 10)
var orShortCircuit = true || safeDivides(0, 10)

output checks object = {
  zeroCheck: zeroCheck
  orShortCircuit: orShortCircuit
}
