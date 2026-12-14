-- Enable Lean's integrated profiler on a file with `set_option profiler true`
-- or run `lean --profile Fib.lean` to record execution and elaboration hotspots.
def fib : Nat → Nat
  | 0 => 0
  | 1 => 1
  | n + 2 => fib n + fib (n + 1)

def main : IO Unit :=
  IO.println (fib 30)
