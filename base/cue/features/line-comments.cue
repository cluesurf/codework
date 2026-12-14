// Double an integer input by multiplying it by two.
#DoubleValue: {
	n:      int
	result: 2 * n // multiply input by 2
}

positive: (#DoubleValue & {n: 6}).result  // 12
negative: (#DoubleValue & {n: -3}).result // -6
