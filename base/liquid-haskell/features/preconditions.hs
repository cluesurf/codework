module Preconditions (safeDiv, guardedDiv) where

{-@ safeDiv :: Int -> { b:Int | b /= 0 } -> Int @-}
safeDiv :: Int -> Int -> Int
safeDiv a b = a `div` b

guardedDiv :: Int -> Int -> Maybe Int
guardedDiv a b =
  if b /= 0
    then Just (safeDiv a b)
    else Nothing

-- Rejected statically by Liquid Haskell because 0 violates { b:Int | b /= 0 }:
-- unguarded = safeDiv 10 0

main :: IO ()
main = do
  print (guardedDiv 10 2)
  print (guardedDiv 10 0)
