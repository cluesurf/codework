package main

import (
	"fmt"
	"strings"
)

func main() {
	address := `Line 1
Line 2`
	lines := strings.Split(address, "\n")
	fmt.Println(address)
	fmt.Println(len(lines))
}
