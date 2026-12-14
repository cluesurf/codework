module SelectiveImports (lowest, highest) where

import Prelude (IO, Int, max, min, print)

lowest :: Int
lowest = min 3 7

highest :: Int
highest = max 3 7

-- abs is not listed in the import list and is rejected at compile time:
-- magnitude = abs (-3)

main :: IO ()
main = print (lowest, highest)
