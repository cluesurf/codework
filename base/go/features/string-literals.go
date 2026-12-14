package main

import (
	"fmt"
	"strings"
)

func main() {
	greeting := "Hello, \"world\"\n"
	fmt.Print(greeting)
	fmt.Println(len(greeting))
	fmt.Println(strings.HasSuffix(greeting, "\n"))
}
