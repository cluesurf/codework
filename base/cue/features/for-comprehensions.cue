// Multi-clause for comprehensions iterate generators with guards in a single expression.
evenSumPairs: [
	for x in [1, 2, 3]
	for y in [10, 20]
	if mod(x + y, 2) == 0 {
		[x, y]
	},
] // [[2, 10], [2, 20]]
