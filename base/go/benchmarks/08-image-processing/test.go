package main

import (
	"fmt"
	"os"
	"strconv"
)

func main() {
	if len(os.Args) < 5 {
		fmt.Fprintln(os.Stderr, "Usage: test.go <input_ppm> <output_pgm> <out_width> <out_height> [workers]")
		os.Exit(1)
	}

	inputPath := os.Args[1]
	outputPath := os.Args[2]
	outW, err1 := strconv.Atoi(os.Args[3])
	outH, err2 := strconv.Atoi(os.Args[4])
	if err1 != nil || err2 != nil || outW <= 0 || outH <= 0 {
		fmt.Fprintln(os.Stderr, "Invalid output dimensions")
		os.Exit(1)
	}

	workers := 1
	if len(os.Args) > 5 {
		if parsed, err := strconv.Atoi(os.Args[5]); err == nil && parsed > 0 {
			workers = parsed
		}
	}

	raw, err := os.ReadFile(inputPath)
	if err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}

	result, err := processImage(raw, outW, outH, workers)
	if err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}

	if err := os.WriteFile(outputPath, result.pgmBytes, 0o644); err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}

	fmt.Printf("dimensions %dx%d min %d max %d mean %.4f sum %d\n", result.width, result.height, result.minByte, result.maxByte, result.mean, result.sum)
}
