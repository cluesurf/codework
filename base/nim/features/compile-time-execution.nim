proc factorial(n: int): int =
  result = 1
  for i in 2 .. n:
    result *= i

const Fact6 = factorial(6)
echo Fact6
