package main

import (
	"fmt"
	"runtime"
	"sync/atomic"
)

func main() {
	var payload int
	var ready atomic.Bool
	done := make(chan int, 1)

	go func() {
		for !ready.Load() {
			runtime.Gosched()
		}
		done <- payload
	}()

	payload = 42
	ready.Store(true)
	fmt.Println(<-done)
}
