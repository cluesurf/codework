{-@ LIQUID "--totality" @-}

module TotalityChecking (listLength) where

{-@ listLength :: xs:[a] -> { n:Nat | n == len xs } / [len xs] @-}
listLength :: [a] -> Int
listLength []         = 0
listLength (_ : rest) = 1 + listLength rest

main :: IO ()
main = print (listLength [1, 2, 3 :: Int])
