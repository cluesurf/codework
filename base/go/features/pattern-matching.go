package main

import "fmt"

func classifyScore(score int) string {
	switch {
	case score == 100:
		return "perfect"
	case score >= 80 && score <= 99:
		return "strong"
	case score >= 60 && score <= 79:
		return "passing"
	default:
		return "retry"
	}
}

func main() {
	for _, score := range []int{100, 88, 65, 42} {
		fmt.Println(score, classifyScore(score))
	}
}
