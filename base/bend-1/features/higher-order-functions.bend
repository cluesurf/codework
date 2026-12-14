def apply_twice(fn, value):
  return fn(fn(value))

def main:
  return apply_twice(lambda x: x + 3, 4)
