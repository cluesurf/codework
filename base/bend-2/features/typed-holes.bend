# Replacing `f(x)` with `?hole` reports expected type `I64`
# with local context `f : I64 -> I64` and `x : I64`.
def apply_twice(+f: I64 -> I64, x: I64) -> I64:
  f(f(x))

def main() -> I64:
  apply_twice(lambda n: n + 3, 4)
