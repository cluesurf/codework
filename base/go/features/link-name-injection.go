package main

import (
	"fmt"
	_ "unsafe"
)

//go:linkname wallClockNano runtime.nanotime
func wallClockNano() int64

func main() {
	fmt.Println(wallClockNano() > 0)
}
