module DocumentationComments (double, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

-- | Doubles an integer value.
-- |
-- | Parameters:
-- | - `n`: The integer input to double.
-- |
-- | Returns `2 * n`.
double :: Int -> Int
double n = n * 2

main :: Effect Unit
main = logShow (double 6)
