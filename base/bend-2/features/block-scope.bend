def block_scope_demo() -> U64 & U64:
  total = 10
  inner_total = do:
    total = 25
    total
  (inner_total, total)

def main() -> U64 & U64:
  block_scope_demo()
