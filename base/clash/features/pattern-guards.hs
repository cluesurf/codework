module PatternGuards where

import Clash.Prelude

comparePair :: (Int, Int) -> String
comparePair (x, y)
  | x == y    = "equal"
  | x > y     = "greater"
  | otherwise = "less"

results :: (String, String, String)
results = (comparePair (4, 4), comparePair (7, 2), comparePair (1, 9))
