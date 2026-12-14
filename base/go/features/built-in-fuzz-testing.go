package main

import (
	"strconv"
	"testing"
)

// Run native fuzzer with: go test -fuzz=FuzzParsePort -fuzztime=100x
func parsePort(raw string) (int, error) {
	return strconv.Atoi(raw)
}

func FuzzParsePort(f *testing.F) {
	f.Add("8080")
	f.Fuzz(func(t *testing.T, raw string) {
		_, _ = parsePort(raw)
	})
}
