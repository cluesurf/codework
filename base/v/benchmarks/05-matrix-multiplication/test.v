module main

import os

fn is_space(b u8) bool {
	return b == ` ` || b == `\t` || b == `\n` || b == `\r`
}

fn next_token(content string, mut pos []int) string {
	len := content.len
	mut p := pos[0]
	for p < len && is_space(content[p]) {
		p++
	}
	if p >= len {
		pos[0] = p
		return ''
	}
	start := p
	for p < len && !is_space(content[p]) {
		p++
	}
	pos[0] = p
	return content[start..p]
}

fn main() {
	if os.args.len < 2 {
		eprintln('Usage: program <input_file>')
		exit(1)
	}

	content := os.read_file(os.args[1]) or {
		eprintln('Failed to open ${os.args[1]}')
		exit(1)
	}

	mut pos := [0]
	n_tok := next_token(content, mut pos)
	if n_tok.len == 0 {
		eprintln('Invalid matrix size')
		exit(1)
	}
	n := n_tok.int()
	if n <= 0 {
		eprintln('Invalid matrix size')
		exit(1)
	}

	count := n * n
	mut a := []f64{len: count}
	mut b := []f64{len: count}

	for i in 0 .. count {
		tok := next_token(content, mut pos)
		if tok.len == 0 {
			eprintln('Unexpected end of matrix A')
			exit(1)
		}
		a[i] = tok.f64()
	}
	for i in 0 .. count {
		tok := next_token(content, mut pos)
		if tok.len == 0 {
			eprintln('Unexpected end of matrix B')
			exit(1)
		}
		b[i] = tok.f64()
	}

	summary := multiply_matrices(n, a, b)
	println('size ${summary.size}')
	println('trace ${summary.trace:.6f}')
	println('sum ${summary.sum:.6f}')
	println('corners ${summary.first:.6f} ${summary.center:.6f} ${summary.last:.6f}')
}
