// Bottom (_|_) is the subtype of every CUE type and represents divergence or conflict.
#RequirePositive: {
	n:      int
	result: int
	if n > 0 {
		result: n
	}
	if n <= 0 {
		result: _|_
	}
}

validValue: (#RequirePositive & {n: 8}).result // 8
#FailedCase: #RequirePositive & {n: -1}
