export type matmul_summary = struct {
	trace: f64,
	sum: f64,
	corner0: f64,
	corner_mid: f64,
	corner_last: f64,
};

export fn matmul(n: size, a: []f64, b: []f64, c: []f64) void = {
	for (let i = 0z; i < n; i += 1) {
		const row_off = i * n;
		for (let k = 0z; k < n; k += 1) {
			const aik = a[row_off + k];
			const b_off = k * n;
			for (let j = 0z; j < n; j += 1) {
				c[row_off + j] += aik * b[b_off + j];
			};
		};
	};
};

export fn clean_zero(v: f64) f64 = {
	return if (v == 0.0) 0.0 else v;
};

export fn summarize_matrix(n: size, c: []f64) matmul_summary = {
	const count = n * n;
	let trace = 0.0;
	for (let i = 0z; i < n; i += 1) {
		trace += c[i * n + i];
	};
	let sum = 0.0;
	for (let i = 0z; i < count; i += 1) {
		sum += c[i];
	};
	const mid = n / 2;
	return matmul_summary {
		trace = clean_zero(trace),
		sum = clean_zero(sum),
		corner0 = clean_zero(c[0]),
		corner_mid = clean_zero(c[mid * n + mid]),
		corner_last = clean_zero(c[count - 1]),
	};
};
