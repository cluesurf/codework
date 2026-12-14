package main

import "fmt"

func updateScore() int {
	score := 10
	score = score + 15
	score = 40
	return score
}

func main() {
	fmt.Println(updateScore())
}
