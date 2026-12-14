def divides(a, b):
  return (b % a) == 0

def main:
  # Binary operators apply in infix position inside expressions
  is_factor = (12 % 3) == 0
  return (divides(3, 12), is_factor)
