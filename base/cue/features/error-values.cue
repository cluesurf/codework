// CUE treats bottom (_|_) as a first-class error value that propagates through expressions.
#Formula: {
	divisor: number
	result:  (10 / divisor) + 5
}

validResult: (#Formula & {divisor: 5}).result // 7

// When divisor is 0, 10 / 0 produces bottom (_|_), which propagates through + 5:
#ZeroCase: #Formula & {divisor: 0}
