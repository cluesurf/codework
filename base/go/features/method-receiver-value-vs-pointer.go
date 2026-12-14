package main

import "fmt"

type Counter struct {
	count int
}

func (c Counter) incrementCopy() {
	c.count++
}

func (c *Counter) incrementInPlace() {
	c.count++
}

func main() {
	counter := Counter{count: 0}
	counter.incrementCopy()
	fmt.Println(counter.count)
	counter.incrementInPlace()
	fmt.Println(counter.count)
}
