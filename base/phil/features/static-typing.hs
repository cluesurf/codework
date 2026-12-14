module StaticTyping (lineTotal, orderTotal) where

lineTotal :: Int -> Int -> Int
lineTotal unitPrice quantity = unitPrice * quantity

orderTotal :: Int
orderTotal = lineTotal 15 3

-- Passing mismatched types fails static typechecking:
-- invalidTotal = lineTotal "15" 3
