package main

import "fmt"

func main() {
	badge := "\u03BB \U0001F680"
	fmt.Println(badge)
	fmt.Printf("%U\n", []rune(badge))
}
