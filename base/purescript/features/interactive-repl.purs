-- Launch the PureScript REPL and evaluate expressions interactively:
--   spago repl
--   > x = 21
--   > x * 2
--   42
module InteractiveRepl (x, result) where

import Prelude

x :: Int
x = 21

result :: Int
result = x * 2
