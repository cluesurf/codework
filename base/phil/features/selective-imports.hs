module SelectiveImports (lowest, highest) where

-- Bring only min and max from Prelude into scope, excluding abs.
import Prelude (Int, min, max)

lowest :: Int
lowest = min 3 7

highest :: Int
highest = max 3 7

-- Referencing abs (-3) here is a compile-time unbound-name error.
