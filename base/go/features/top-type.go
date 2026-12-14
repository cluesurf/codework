package main

import (
	"fmt"
	"strconv"
)

func describeAny(value any) string {
	switch typed := value.(type) {
	case int:
		return strconv.Itoa(typed)
	case string:
		return typed
	case bool:
		return strconv.FormatBool(typed)
	default:
		return fmt.Sprint(typed)
	}
}

func main() {
	fmt.Println(describeAny(42))
	fmt.Println(describeAny("ok"))
	fmt.Println(describeAny(true))
}
