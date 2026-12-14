// A definition can reference itself recursively while concrete guards bound evaluation.
#Factorial: {
	n:      int & >=0
	result: int
	if n <= 1 {
		result: 1
	}
	if n > 1 {
		let prev = n - 1
		result: n * (#Factorial & {n: prev}).result
	}
}

factFive: (#Factorial & {n: 5}).result // 120
factZero: (#Factorial & {n: 0}).result // 1
