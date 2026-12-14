package main

import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"

main :: proc() {
	if len(os.args) < 2 {
		fmt.eprintln("Usage: program <matrix_file>")
		os.exit(1)
	}

	data, read_err := os.read_entire_file(os.args[1], context.allocator)
	if read_err != nil {
		fmt.eprintf("Failed to read %s\n", os.args[1])
		os.exit(1)
	}
	defer delete(data)

	tokens := strings.fields(string(data))
	defer delete(tokens)

	if len(tokens) == 0 {
		fmt.eprintln("Empty matrix file")
		os.exit(1)
	}

	n, n_ok := strconv.parse_int(tokens[0])
	if !n_ok || n <= 0 {
		fmt.eprintln("Invalid matrix size")
		os.exit(1)
	}

	count := n * n
	if len(tokens) < 1 + 2 * count {
		fmt.eprintln("Truncated matrix file")
		os.exit(1)
	}

	a := make([]f64, count)
	b := make([]f64, count)
	c := make([]f64, count)
	defer delete(a)
	defer delete(b)
	defer delete(c)

	for i := 0; i < count; i += 1 {
		v, vok := strconv.parse_f64(tokens[1 + i])
		if !vok {
			fmt.eprintln("Invalid float in matrix A")
			os.exit(1)
		}
		a[i] = v
	}
	for i := 0; i < count; i += 1 {
		v, vok := strconv.parse_f64(tokens[1 + count + i])
		if !vok {
			fmt.eprintln("Invalid float in matrix B")
			os.exit(1)
		}
		b[i] = v
	}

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
	fmt.printf("size %d\n", n)
	fmt.printf("trace %.6f\n", trace)
	fmt.printf("sum %.6f\n", sum)
	fmt.printf("corners %.6f %.6f %.6f\n", c[0], c[mid * n + mid], c[count - 1])
}
