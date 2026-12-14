var evens = filter(range(1, 10), n => n % 2 == 0)
var squares = [for n in evens: n * n]

output evenSquares int[] = squares
