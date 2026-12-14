module FirstClassFunctions

addOne : Int -> Int
addOne x = x + 1

square : Int -> Int
square x = x * x

applyAll : List (Int -> Int) -> Int -> Int
applyAll ops initial = foldl (\acc, fn => fn acc) initial ops

result : Int
result = applyAll [addOne, square] 3
