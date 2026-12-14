package main

import (
	"fmt"
	"strconv"
)

func main() {
	value := "42"
	if value, err := strconv.Atoi(value); err == nil {
		{
			value := value * 2
			fmt.Println(value)
		}
	}
}
