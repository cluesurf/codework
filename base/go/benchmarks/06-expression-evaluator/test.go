package main

import (
	"bufio"
	"fmt"
	"math"
	"os"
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

	writer := bufio.NewWriter(os.Stdout)
	for _, raw := range strings.Split(string(data), "\n") {
		line := strings.TrimSpace(raw)
		if line == "" || strings.HasPrefix(line, "#") {
			continue
		}
		expr, err := parseLine(line)
		if err != nil {
			fmt.Fprintf(writer, "error %s\n", err.Error())
			continue
		}
		val, err := evaluate(expr, nil)
		if err != nil {
			fmt.Fprintf(writer, "error %s\n", err.Error())
			continue
		}
		if math.Abs(val) < 1e-12 {
			val = 0.0
		}
		fmt.Fprintf(writer, "ok %.6f\n", val)
	}
	writer.Flush()
}
