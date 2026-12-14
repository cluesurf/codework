package main

import "fmt"

func main() {
	maskA := 0b1100
	maskB := 0b1010
	fmt.Println(maskA & maskB)
	fmt.Println(maskA | maskB)
	fmt.Println(maskA ^ maskB)
	fmt.Println(^maskA & 0b1111)
}
