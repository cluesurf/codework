package main

import "fmt"

func main() {
	isReady := true
	hasError := false
	fmt.Println(isReady && !hasError)
	fmt.Println(!isReady || hasError)
	fmt.Printf("%T\n", isReady)
}
