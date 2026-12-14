-- Pure referentially transparent state functions with zero side effects
AG (squareSum(a, b) = a * a + b * b)
AG (a = 3 && b = 4 -> squareSum(a, b) = 25)
AG (squareSum(a, b) = squareSum(a, b))
