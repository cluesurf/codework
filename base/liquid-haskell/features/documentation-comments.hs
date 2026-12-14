module DocumentationComments (double) where

-- | Doubles an integer value and verifies the exact linear result.
{-@ double :: n:Int -> { v:Int | v == 2 * n } @-}
double
  :: Int -- ^ Input integer to double
  -> Int -- ^ Twice the input value
double n = n * 2

main :: IO ()
main = print (double 6)
