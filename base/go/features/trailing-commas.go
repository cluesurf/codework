package main

import "fmt"

func joinTwo(
	first string,
	second string,
) string {
	return first + "-" + second
}

func main() {
	colors := []string{
		"red",
		"green",
		"blue",
	}
	fmt.Println(len(colors))
	fmt.Println(joinTwo(
		"red",
		"blue",
	))
}
