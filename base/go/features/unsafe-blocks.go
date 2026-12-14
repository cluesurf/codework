package main

import (
	"fmt"
	"unsafe"
)

func readUnchecked(items []int, index int) int {
	base := unsafe.Pointer(&items[0])
	offset := uintptr(index) * unsafe.Sizeof(items[0])
	return *(*int)(unsafe.Add(base, offset))
}

func main() {
	items := []int{10, 20, 30}
	fmt.Println(readUnchecked(items, 2))
}
