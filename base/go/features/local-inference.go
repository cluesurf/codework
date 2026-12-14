package main

import "fmt"

func summarize() int {
	count := 42
	scores := []float64{1.5, 2.5}
	return count + len(scores)
}

func main() {
	fmt.Println(summarize())
}
