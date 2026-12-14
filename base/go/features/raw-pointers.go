package main

import (
	"fmt"
	"unsafe"
)

func main() {
	count := 10
	rawPointer := unsafe.Pointer(&count)
	*(*int)(rawPointer) = 25
	fmt.Println(count)
}
