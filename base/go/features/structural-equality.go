package main

import "fmt"

type Node struct {
	label  string
	values [2]int
}

func main() {
	first := &Node{label: "a", values: [2]int{1, 2}}
	second := &Node{label: "a", values: [2]int{1, 2}}
	other := &Node{label: "a", values: [2]int{1, 3}}
	fmt.Println(*first == *second)
	fmt.Println(*first == *other)
	fmt.Println(first == second)
}
