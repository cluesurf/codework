// List comprehensions filter and transform sequences in one declarative expression.
import "list"

evenSquares: [
	for n in list.Range(1, 11, 1) if mod(n, 2) == 0 {
		n * n
	},
] // [4, 16, 36, 64, 100]
