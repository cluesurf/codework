module WildcardPatterns where

import Clash.Prelude

middle :: (a, b, c) -> b
middle (_, y, _) = y

value :: String
value = middle (1 :: Int, "center", True)
