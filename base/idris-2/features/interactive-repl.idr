-- Launch the Idris 2 REPL and evaluate expressions interactively:
--   idris2 interactive-repl.idr
--   InteractiveRepl> :let x = 21
--   InteractiveRepl> x * 2
--   42
module InteractiveRepl

x : Int
x = 21

result : Int
result = x * 2
