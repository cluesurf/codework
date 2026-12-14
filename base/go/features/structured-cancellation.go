package main

import (
	"context"
	"fmt"
	"sync"
)

func runScope() (cancelled bool) {
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	var wg sync.WaitGroup
	wg.Add(2)
	go func() { defer wg.Done(); cancel() }()
	go func() {
		defer wg.Done()
		<-ctx.Done()
		cancelled = true
	}()
	wg.Wait()
	return cancelled
}

func main() { fmt.Println(runScope()) }
