module Main

import StdEnv

addOne :: Int -> Int
addOne x = x + 1

square :: Int -> Int
square x = x * x

pipeline :: [Int -> Int]
pipeline = [addOne, square]

Start :: Int
Start = foldl (\acc f -> f acc) 3 pipeline
