package main

import (
	"fmt"
	"sync/atomic"
)

type Session struct{ id int }

func main() {
	var ticks atomic.Int64
	done := make(chan struct{})
	go func() {
		for {
			select {
			case <-done: return
			default: ticks.Add(1)
			}
		}
	}()
	for i := 0; i < 100000; i++ { _ = &Session{id: i} }
	close(done)
	fmt.Println(ticks.Load() >= 0)
}
