module StaticTyping (lineTotal) where

{-@ lineTotal :: Nat -> Nat -> Nat @-}
lineTotal :: Int -> Int -> Int
lineTotal unitPrice quantity = unitPrice * quantity

main :: IO ()
main = print (lineTotal 15 3)
