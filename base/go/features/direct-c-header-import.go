package main

/*
#cgo LDFLAGS: -lm
#include <math.h>
*/
import "C"
import "fmt"

func main() {
	fmt.Printf("%.1f\n", float64(C.sqrt(81.0)))
}
