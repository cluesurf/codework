package main

import "fmt"

func readAt(numbers [3]int, index int) int {
	return numbers[index]
}

func safeReadAt(numbers [3]int, index int) (value int, recovered any) {
	defer func() {
		recovered = recover()
	}()
	return readAt(numbers, index), nil
}

func main() {
	numbers := [3]int{10, 20, 30}
	fmt.Println(readAt(numbers, 2))
	_, boundsError := safeReadAt(numbers, 5)
	fmt.Println(boundsError)
}
