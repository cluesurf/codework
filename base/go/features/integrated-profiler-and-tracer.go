package main

import (
	"fmt"
	"os"
	"runtime/pprof"
)

// Inspect profile with: go tool pprof cpu.prof
func fib(n int) int {
	if n <= 1 {
		return n
	}
	return fib(n-1) + fib(n-2)
}

func main() {
	file, _ := os.Create("cpu.prof")
	defer file.Close()
	_ = pprof.StartCPUProfile(file)
	defer pprof.StopCPUProfile()
	fmt.Println(fib(30))
}
