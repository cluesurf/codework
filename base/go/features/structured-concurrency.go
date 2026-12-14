package main

import (
	"fmt"
	"sync"
)

func scopedSum() int {
	var wg sync.WaitGroup
	var left, right int
	wg.Add(2)
	go func() { defer wg.Done(); left = 2 * 21 }()
	go func() { defer wg.Done(); right = 1 + 1 }()
	wg.Wait()
	return left + right
}

func main() {
	fmt.Println(scopedSum())
}
