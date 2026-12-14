-- Interactive session in Clash's REPL (`clashi`):
-- clashi> let x = 21 :: Int
-- clashi> x * 2
-- 42
module InteractiveRepl where

import Clash.Prelude

x :: Int
x = 21

doubled :: Int
doubled = x * 2
