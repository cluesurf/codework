// CUE evaluation is strictly pure: definitions have zero I/O or global mutation capabilities.
#SquareSum: {
	a:      int
	b:      int
	result: a * a + b * b
}

total: (#SquareSum & {a: 3, b: 4}).result // 25
