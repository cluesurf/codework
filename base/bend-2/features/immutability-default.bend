# Bindings are immutable by default; state advances through pure values.
def step_counter(count: Nat) -> Nat:
  1n + count

def main() -> Nat & Nat & Nat:
  base = 10n
  next = base + 5n
  count = step_counter(step_counter(0n))
  (base, next, count)
