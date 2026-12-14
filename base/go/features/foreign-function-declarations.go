package main

/*
#include <stdlib.h>
*/
import "C"
import "fmt"

func cAbs(value int32) int32 {
	return int32(C.abs(C.int(value)))
}

func main() {
	fmt.Println(cAbs(-42))
	fmt.Println(cAbs(17))
}
