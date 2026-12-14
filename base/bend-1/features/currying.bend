def multiply():
  return lambda a: lambda b: a * b

def main:
  double = multiply()(2)
  return double(9)
