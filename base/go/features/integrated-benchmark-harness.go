package main

import "testing"

// Run microbenchmark: go test -bench=BenchmarkSum100 -benchmem
func sum100() int {
	total := 0
	for i := 1; i <= 100; i++ {
		total += i
	}
	return total
}

func BenchmarkSum100(b *testing.B) {
	for i := 0; i < b.N; i++ {
		_ = sum100()
	}
}
