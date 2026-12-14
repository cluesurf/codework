package main

import "fmt"

func pair() (int, int) {
	return 10, 42
}

func secondValue() int {
	_, keep := pair()
	return keep
}

func main() {
	fmt.Println(secondValue())
}
