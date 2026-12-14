module FunctionComposition exposing (increment, incrementThenSquare, sample, square)


increment : Int -> Int
increment x =
    x + 1


square : Int -> Int
square x =
    x * x


incrementThenSquare : Int -> Int
incrementThenSquare =
    square << increment


sample : Int
sample =
    incrementThenSquare 4
