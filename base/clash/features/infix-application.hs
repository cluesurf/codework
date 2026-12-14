module InfixApplication where

import Clash.Prelude

divides :: Int -> Int -> Bool
divides a b = b `mod` a == 0

isDivisible :: Bool
isDivisible = 3 `divides` 12
