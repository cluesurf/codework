package main

Matrix_Summary :: struct {
	size:  int,
	trace: f64,
	sum:   f64,
	c00:   f64,
	cmid:  f64,
	clast: f64,
}

multiply_matrices :: proc(n: int, a: []f64, b: []f64) -> Matrix_Summary {
	count := n * n
	c := make([]f64, count)
	defer delete(c)

	for i := 0; i < n; i += 1 {
		i_row := i * n
		for k := 0; k < n; k += 1 {
			aik := a[i_row + k]
			k_row := k * n
			for j := 0; j < n; j += 1 {
				c[i_row + j] += aik * b[k_row + j]
			}
		}
	}

	trace: f64 = 0.0
	for i := 0; i < n; i += 1 {
		trace += c[i * n + i]
	}

	sum: f64 = 0.0
	for i := 0; i < count; i += 1 {
		sum += c[i]
	}

	mid := n / 2
	return Matrix_Summary{
		size  = n,
		trace = trace,
		sum   = sum,
		c00   = c[0],
		cmid  = c[mid * n + mid],
		clast = c[count - 1],
	}
}
