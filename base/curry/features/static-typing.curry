module StaticTyping (lineTotal) where

lineTotal :: Int -> Int -> Int
lineTotal unitPrice quantity = unitPrice * quantity

-- Passing a non-Int value is rejected by the static type checker:
-- badTotal = lineTotal "15" 3

main :: IO ()
main = print (lineTotal 15 3)
