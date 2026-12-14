package main

import "fmt"

func describeAny(object any) int {
	switch value := object.(type) {
	case int:
		return value * 2
	case string:
		return len(value)
	default:
		return 0
	}
}

func main() {
	fmt.Println(describeAny(21))
	fmt.Println(describeAny("hello"))
	fmt.Println(describeAny(true))
}
