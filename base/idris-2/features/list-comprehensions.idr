module ListComprehensions

evenSquares : List Int
evenSquares = [x * x | x <- [1..10], mod x 2 == 0]
