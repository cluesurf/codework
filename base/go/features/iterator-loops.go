package main

import "fmt"

func totalChars(words []string) int {
	total := 0
	for _, word := range words {
		total += len(word)
	}
	return total
}

func main() {
	fmt.Println(totalChars([]string{"ant", "bear", "cat"}))
	fmt.Println(totalChars(nil))
}
