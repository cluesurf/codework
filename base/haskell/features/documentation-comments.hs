module DocumentationComments (double) where

-- | Multiply an integer by two.
--
-- >>> double 6
-- 12
double
  :: Int -- ^ Input integer to double
  -> Int -- ^ Doubled result
double n = n * 2

main :: IO ()
main = print (double 6)
