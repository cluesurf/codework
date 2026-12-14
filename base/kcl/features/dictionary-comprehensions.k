oddSquares = lambda numbers: [int] -> {str:int} {
    { str(n): n * n for n in numbers if n % 2 == 1 }
}

squares = oddSquares([1, 2, 3, 4, 5])
assert squares == { "1": 1, "3": 9, "5": 25 }
