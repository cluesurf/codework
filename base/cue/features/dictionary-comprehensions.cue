// A struct comprehension filters and projects key-value pairs in a single expression.
squares: {
	for n in [1, 2, 3, 4, 5] if mod(n, 2) == 1 {
		"\(n)": n * n
	}
} // {"1": 1, "3": 9, "5": 25}
