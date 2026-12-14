-- Lean compiles declarations into portable IR bytecode stored in `.olean` files
-- and executes them directly on Lean's built-in bytecode VM:
--   lean --run Hello.lean
def main : IO Unit :=
  IO.println "Hello, Ada!"
