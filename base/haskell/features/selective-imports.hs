module SelectiveImports (lowest, highest) where

import Prelude (IO, Int, max, min, print)

lowest :: Int
lowest = min 3 7

highest :: Int
highest = max 3 7

-- abs was not imported and fails at compile time:
-- magnitude = abs (-3) -- Variable not in scope: abs

main :: IO ()
main = print (lowest, highest)
