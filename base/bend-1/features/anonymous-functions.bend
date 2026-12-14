def make_adder(step):
  return lambda x: x + step

def main:
  add_five = make_adder(5)
  return add_five(7)
