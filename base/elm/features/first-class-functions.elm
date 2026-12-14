module FirstClassFunctions exposing (addOne, applyAll, sample, square)


addOne : Int -> Int
addOne x =
    x + 1


square : Int -> Int
square x =
    x * x


applyAll : List (a -> a) -> a -> a
applyAll operations initial =
    List.foldl (\operation value -> operation value) initial operations


sample : Int
sample =
    applyAll [ addOne, square ] 3
