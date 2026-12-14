def base_offset() -> U64:
  10

def add_base(x: U64) -> U64:
  x + base_offset()

def caller() -> U64:
  base = 100
  # Local `base` never overrides the lexical definition referenced by `add_base`.
  add_base(5)

def main() -> U64:
  caller()
