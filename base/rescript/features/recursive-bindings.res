let computeFactorial = (input: int): int => {
  let rec factorial = (n: int): int =>
    if n <= 1 {
      1
    } else {
      n * factorial(n - 1)
    }
  factorial(input)
}

assert(computeFactorial(5) == 120)
assert(computeFactorial(0) == 1)
Console.log((computeFactorial(5), computeFactorial(0)))
