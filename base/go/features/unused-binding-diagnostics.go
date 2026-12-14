package main

import "fmt"

func computeArea(width, height int) int {
	// Leaving extra unread fails compilation: "extra declared and not used".
	extra := width + height
	_ = extra
	return width * height
}

func main() {
	fmt.Println(computeArea(6, 7))
}
