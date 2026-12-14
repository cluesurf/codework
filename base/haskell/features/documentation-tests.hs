-- Execute embedded Haddock doctests with doctest:
--   doctest documentation-tests.hs
module DocumentationTests (double) where

-- | Double an integer.
--
-- >>> double 4
-- 8
double :: Int -> Int
double n = n * 2

main :: IO ()
main = print (double 4)
