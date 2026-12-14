package main

import (
	"fmt"
	"unsafe"
)

func main() {
	var small int8 = 127
	var port uint16 = 65535
	var counter int64 = 1000000000000
	fmt.Println(unsafe.Sizeof(small), small)
	fmt.Println(unsafe.Sizeof(port), port)
	fmt.Println(unsafe.Sizeof(counter), counter)
}
