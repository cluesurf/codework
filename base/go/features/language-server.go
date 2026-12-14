package main

import "fmt"

// gopls reports hover signature: func greet(name string) string
func greet(name string) string {
	return "Hello, " + name + "!"
}

func main() {
	fmt.Println(greet("Ada"))
}
