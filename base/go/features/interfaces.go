package main

import "fmt"

type Greeter interface {
	Greet(name string) string
}

type FriendlyGreeter struct{}

func (FriendlyGreeter) Greet(name string) string {
	return "Hello, " + name + "!"
}

func main() {
	var greeter Greeter = FriendlyGreeter{}
	fmt.Println(greeter.Greet("Ada"))
}
