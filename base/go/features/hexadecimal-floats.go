package main

import "fmt"

func main() {
	exactHalfPlus := 0x1.8p-1
	sixteen := 0x1.0p4
	fmt.Println(exactHalfPlus == 0.75, exactHalfPlus, sixteen)
}
