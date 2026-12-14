-- Module Stats exports min, max, and abs; only min and max are imported.
module SelectiveImports (bounds) where

import Prelude hiding (abs, max, min)
import Stats (max, min)

bounds :: Int -> Int -> (Int, Int)
bounds a b = (min a b, max a b)

-- Referencing abs (-3) here is a compile-time not-in-scope error.

main :: IO ()
main = print (bounds 3 7)
