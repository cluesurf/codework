evenSquares = lambda limit: int -> [int] {
    [n * n for n in range(1, limit + 1) if n % 2 == 0]
}

assert evenSquares(10) == [4, 16, 36, 64, 100]
