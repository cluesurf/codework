module main

pub struct MatrixSummary {
pub:
	size   int
	trace  f64
	sum    f64
	first  f64
	center f64
	last   f64
}

pub fn matmul(n int, a []f64, b []f64, mut c []f64) {
	for i in 0 .. n {
		i_row := i * n
		for k in 0 .. n {
			aik := a[i_row + k]
			k_row := k * n
			for j in 0 .. n {
				c[i_row + j] += aik * b[k_row + j]
			}
		}
	}
}

pub fn multiply_matrices(n int, a []f64, b []f64) MatrixSummary {
	count := n * n
	mut c := []f64{len: count, init: 0.0}
	matmul(n, a, b, mut c)

	mut trace := 0.0
	for i in 0 .. n {
		trace += c[i * n + i]
	}
	mut sum := 0.0
	for i in 0 .. count {
		sum += c[i]
	}

	mid := n / 2
	return MatrixSummary{
		size: n
		trace: trace
		sum: sum
		first: c[0]
		center: c[mid * n + mid]
		last: c[count - 1]
	}
}
