-- Evaluate interactively with `futhark repl`:
--   > let x = 21i64
--   > x * 2
--   42i64
def x : i64 = 21

entry main : i64 =
  x * 2
