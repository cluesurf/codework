package main

import "fmt"

func main() {
	binary := 0b101010
	octal := 0o52
	hexadecimal := 0x2A
	fmt.Println(binary, octal, hexadecimal)
	fmt.Println(binary == 42 && octal == 42 && hexadecimal == 42)
}
