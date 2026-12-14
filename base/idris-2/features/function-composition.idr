module FunctionComposition

increment : Int -> Int
increment x = x + 1

square : Int -> Int
square x = x * x

incrementThenSquare : Int -> Int
incrementThenSquare = square . increment

result : Int
result = incrementThenSquare 4
