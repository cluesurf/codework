module DecreasesClauses (ack) where

{-@ ack :: m:Nat -> n:Nat -> Nat / [m, n] @-}
ack :: Int -> Int -> Int
ack 0 n = n + 1
ack m 0 = ack (m - 1) 1
ack m n = ack (m - 1) (ack m (n - 1))

-- Omitting the lexicographic / [m, n] measure causes a Liquid Haskell termination error.

main :: IO ()
main = print (ack 2 3)
