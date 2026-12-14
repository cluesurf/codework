uses java.math.BigInteger

function factorial(n : int) : BigInteger {
  var result = 1bi
  for (i in 2..n) {
    result = result * BigInteger.valueOf(i)
  }
  return result
}

var power = 2bi.pow(100)
print(power)
print(factorial(30))
