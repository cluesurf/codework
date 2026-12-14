def hypotenuse(width, height):
  square = lambda value: value * value
  return (square(width) + square(height)) ** 0.5

def main:
  return hypotenuse(3.0, 4.0)
