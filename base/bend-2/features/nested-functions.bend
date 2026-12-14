import Base

def hypotenuse(width: F64, height: F64) -> F64:
  def square(+value: F64) -> F64:
    value * value
  F64.sqrt(square(width) + square(height))

def main() -> F64 & F64:
  (hypotenuse(3.0, 4.0), hypotenuse(5.0, 12.0))
