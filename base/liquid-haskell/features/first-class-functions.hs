module FirstClassFunctions (addOne, square, applyAll) where

addOne :: Int -> Int
addOne x = x + 1

square :: Int -> Int
square x = x * x

applyAll :: [a -> a] -> a -> a
applyAll ops initial = foldl (\acc f -> f acc) initial ops

main :: IO ()
main = print (applyAll [addOne, square] 3)
