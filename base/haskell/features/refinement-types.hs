-- Verify statically with LiquidHaskell:
--   ghc -fplugin=LiquidHaskell refinement-types.hs
module RefinementTypes (divide) where

{-@ type NonZero = {v:Int | v /= 0} @-}

{-@ divide :: Int -> NonZero -> Int @-}
divide :: Int -> Int -> Int
divide numerator denominator = numerator `div` denominator

-- Rejected statically by LiquidHaskell because 0 violates NonZero:
-- badCall = divide 20 0

main :: IO ()
main = print (divide 20 4)
