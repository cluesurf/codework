def make_adder():
  base = 10
  return lambda x: x + base

def caller(add_base):
  base = 100
  return add_base(5)

def main:
  add_base = make_adder()
  return caller(add_base)
