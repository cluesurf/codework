def factorial(n):
  switch n:
    case 0:
      return 1
    case _:
      return n * factorial(n - 1)

def main:
  return factorial(5)
