def make_adder(step: U64) -> (U64 -> U64):
  lambda x: x + step

def main() -> U64 & U64:
  add_five = make_adder(5)
  add_ten = make_adder(10)
  (add_five(7), add_ten(3))
