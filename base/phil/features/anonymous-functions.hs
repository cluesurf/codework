module AnonymousFunctions (makeAdder, addFive, sampleResults) where

makeAdder :: Int -> (Int -> Int)
makeAdder step = \value -> value + step

addFive :: Int -> Int
addFive = makeAdder 5

sampleResults :: (Int, Int)
sampleResults = (addFive 7, makeAdder 10 3)
