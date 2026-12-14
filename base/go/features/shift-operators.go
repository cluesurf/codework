package main

import "fmt"

func main() {
	leftShift := 3 << 2
	var signed int32 = -16
	arithmeticRight := signed >> 2
	logicalRight := uint32(signed) >> 2
	fmt.Println(leftShift)
	fmt.Println(arithmeticRight)
	fmt.Println(logicalRight)
}
