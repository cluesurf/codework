module RefinementTypes (divide) where

{-@ type NonZero = { x:Int | x /= 0 } @-}

{-@ divide :: Int -> NonZero -> Int @-}
divide :: Int -> Int -> Int
divide n d = n `div` d

-- Statically rejected by Liquid Haskell:
-- invalid = divide 20 0

main :: IO ()
main = print (divide 20 4)
