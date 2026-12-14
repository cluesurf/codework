package main

import (
	"bufio"
	"fmt"
	"os"
	"sort"
	"strconv"
)

type wordCount struct {
	word  string
	count int
}

func main() {
	if len(os.Args) < 2 {
		fmt.Fprintln(os.Stderr, "Usage: main.go <input_file> [top_n]")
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

	counts := make(map[string]int)
	total := 0
	start := -1

	for i := 0; i < len(data); i++ {
		b := data[i]
		if b >= 'A' && b <= 'Z' {
			data[i] = b + 32
			if start < 0 {
				start = i
			}
		} else if b >= 'a' && b <= 'z' {
			if start < 0 {
				start = i
			}
		} else if start >= 0 {
			counts[string(data[start:i])]++
			total++
			start = -1
		}
	}
	if start >= 0 {
		counts[string(data[start:])]++
		total++
	}

	entries := make([]wordCount, 0, len(counts))
	for word, count := range counts {
		entries = append(entries, wordCount{word: word, count: count})
	}

	sort.Slice(entries, func(i, j int) bool {
		if entries[i].count != entries[j].count {
			return entries[i].count > entries[j].count
		}
		return entries[i].word < entries[j].word
	})

	limit := topN
	if limit > len(entries) {
		limit = len(entries)
	}

	writer := bufio.NewWriter(os.Stdout)
	for i := 0; i < limit; i++ {
		fmt.Fprintf(writer, "%s %d\n", entries[i].word, entries[i].count)
	}
	fmt.Fprintf(writer, "total %d unique %d\n", total, len(counts))
	writer.Flush()
}
