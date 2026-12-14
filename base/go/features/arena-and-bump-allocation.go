package main

import "fmt"

type Node struct{ value int }
type BumpArena struct {
	nodes []Node
	used  int
}

func (a *BumpArena) Alloc(value int) *Node {
	a.nodes[a.used].value = value
	a.used++
	return &a.nodes[a.used-1]
}

func (a *BumpArena) Reset() { a.used = 0 }

func main() {
	arena := BumpArena{nodes: make([]Node, 8)}
	a, b, c := arena.Alloc(1), arena.Alloc(2), arena.Alloc(3)
	fmt.Println(a.value+b.value+c.value, arena.used)
	arena.Reset()
	fmt.Println(arena.used)
}
