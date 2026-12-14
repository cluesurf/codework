-- Start PAKCS or KiCS2 and evaluate expressions interactively:
--   pakcs :l InteractiveRepl
--   InteractiveRepl> x
--   21
--   InteractiveRepl> x * 2
--   42
module InteractiveRepl (x, result) where

x :: Int
x = 21

result :: Int
result = x * 2
