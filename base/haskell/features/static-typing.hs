module StaticTyping (lineTotal, total) where

lineTotal :: Int -> Int -> Int
lineTotal unitPrice quantity = unitPrice * quantity

total :: Int
total = lineTotal 15 3
