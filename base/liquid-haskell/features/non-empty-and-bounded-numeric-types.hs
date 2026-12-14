module NonEmptyAndBoundedNumericTypes (scaleScore) where

{-@ type Percentage = { v:Int | 0 <= v && v <= 100 } @-}

{-@ scaleScore :: p:Percentage -> { v:Percentage | v == p } @-}
scaleScore :: Int -> Int
scaleScore p = p

-- Statically rejected by Liquid Haskell because 120 violates 0 <= v && v <= 100:
-- outOfRange = scaleScore 120

main :: IO ()
main = print (scaleScore 75)
