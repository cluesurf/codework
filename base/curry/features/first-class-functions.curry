module FirstClassFunctions (addOne, square, applyAll) where

addOne :: Int -> Int
addOne x = x + 1

square :: Int -> Int
square x = x * x

applyAll :: [a -> a] -> a -> a
applyAll operations initial = foldl (\acc fn -> fn acc) initial operations

main :: IO ()
main = print (applyAll [addOne, square] 3)
