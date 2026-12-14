package main

import "fmt"

func stringLengthOrMinusOne(value any) int {
	text, ok := value.(string)
	if !ok {
		return -1
	}
	return len(text)
}

func main() {
	fmt.Println(stringLengthOrMinusOne("hello"))
	fmt.Println(stringLengthOrMinusOne(42))
}
