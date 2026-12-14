module Main

import StdEnv

lineTotal :: Int Int -> Int
lineTotal unitPrice quantity = unitPrice * quantity

// Passing a non-Int such as lineTotal "15" 3 fails static type checking
Start :: Int
Start = lineTotal 15 3
