module AnonymousFunctions where

import Clash.Prelude

makeAdder :: Int -> (Int -> Int)
makeAdder step = \x -> x + step

addFive :: Int -> Int
addFive = makeAdder 5

result :: Int
result = addFive 7
