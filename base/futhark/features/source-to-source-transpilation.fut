-- Transpile typed Futhark source into readable C or Python source files:
--   futhark c --library source-to-source-transpilation.fut -o greet_c
--   futhark python --library source-to-source-transpilation.fut -o greet_py
entry greet [n] (name: [n]u8) : []u8 =
  "Hello, " ++ name ++ "!"

entry main : []u8 =
  greet "Ada"
