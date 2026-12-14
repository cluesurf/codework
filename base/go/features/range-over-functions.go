package main

import (
	"fmt"
	"iter"
)

func backward(items []string) iter.Seq[string] {
	return func(yield func(string) bool) {
		for i := len(items) - 1; i >= 0; i-- {
			if !yield(items[i]) { return }
		}
	}
}

func main() {
	var collected []string
	for item := range backward([]string{"a", "b", "c"}) {
		collected = append(collected, item)
		if item == "b" { break }
	}
	fmt.Println(collected)
}
