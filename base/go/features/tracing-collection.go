package main

import (
	"fmt"
	"runtime"
)

type Node struct {
	value string
	next  *Node
}

func makeOrphanCycle() {
	a := &Node{value: "a"}
	b := &Node{value: "b", next: a}
	a.next = b
}

func main() {
	head := &Node{value: "head", next: &Node{value: "middle", next: &Node{value: "tail"}}}
	makeOrphanCycle()
	runtime.GC()
	fmt.Println(head.next.next.value)
}
