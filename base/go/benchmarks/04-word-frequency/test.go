package main

import (
	"bufio"
	"fmt"
	"os"
	"strconv"
)

func main() {
	if len(os.Args) < 2 {
		fmt.Fprintln(os.Stderr, "Usage: test.go <input_file> [top_n]")
		os.Exit(1)
	}

	filePath := os.Args[1]
	topN := 10
	if len(os.Args) > 2 {
		parsed, err := strconv.Atoi(os.Args[2])
		if err != nil {
			fmt.Fprintln(os.Stderr, "Invalid top_n")
			os.Exit(1)
		}
		topN = parsed
	}
	if topN < 0 {
		topN = 0
	}

	data, err := os.ReadFile(filePath)
	if err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}

	report := countWords(data)

	limit := topN
	if limit > len(report.entries) {
		limit = len(report.entries)
	}

	writer := bufio.NewWriter(os.Stdout)
	for i := 0; i < limit; i++ {
		fmt.Fprintf(writer, "%s %d\n", report.entries[i].word, report.entries[i].count)
	}
	fmt.Fprintf(writer, "total %d unique %d\n", report.total, report.unique)
	writer.Flush()
}
