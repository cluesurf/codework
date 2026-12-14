module FirstClassFunctions (addOne, square, applyAll, pipelineResult) where

addOne :: Int -> Int
addOne x = x + 1

square :: Int -> Int
square x = x * x

applyAll :: [a -> a] -> a -> a
applyAll operations initial = foldl (\acc fn -> fn acc) initial operations

pipelineResult :: Int
pipelineResult = applyAll [addOne, square] 3
