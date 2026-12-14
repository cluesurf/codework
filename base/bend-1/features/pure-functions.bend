# Pure functions cannot perform I/O or global mutation in interaction nets.
def square_sum(a, b):
  return a * a + b * b

def main:
  return square_sum(3, 4)
