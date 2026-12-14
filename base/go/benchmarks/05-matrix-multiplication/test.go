package main

import (
	"fmt"
	"os"
	"strconv"
	"strings"
)

func main() {
	if len(os.Args) < 2 {
		fmt.Fprintln(os.Stderr, "Usage: test.go <input_file>")
		os.Exit(1)
	}

	data, err := os.ReadFile(os.Args[1])
	if err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}

	tokens := strings.Fields(string(data))
	if len(tokens) == 0 {
		fmt.Fprintln(os.Stderr, "Empty matrix input")
		os.Exit(1)
	}

	size, err := strconv.Atoi(tokens[0])
	if err != nil || size < 1 {
		fmt.Fprintln(os.Stderr, "Invalid matrix dimension")
		os.Exit(1)
	}

	count := size * size
	if len(tokens) < 1+2*count {
		fmt.Fprintln(os.Stderr, "Insufficient matrix entries")
		os.Exit(1)
	}

	left := make([]float64, count)
	right := make([]float64, count)

	for i := 0; i < count; i++ {
		v, err := strconv.ParseFloat(tokens[1+i], 64)
		if err != nil {
			fmt.Fprintln(os.Stderr, err)
			os.Exit(1)
		}
		left[i] = v
	}
	for i := 0; i < count; i++ {
		v, err := strconv.ParseFloat(tokens[1+count+i], 64)
		if err != nil {
			fmt.Fprintln(os.Stderr, err)
			os.Exit(1)
		}
		right[i] = v
	}

	summary := multiplyMatrices(size, left, right)
	fmt.Printf("size %d\n", summary.size)
	fmt.Printf("trace %.6f\n", summary.trace)
	fmt.Printf("sum %.6f\n", summary.sum)
	fmt.Printf("corners %.6f %.6f %.6f\n", summary.corners[0], summary.corners[1], summary.corners[2])
}
