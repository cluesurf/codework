package main

import "fmt"

func permissions(role string) []string {
	var granted []string
	switch role {
	case "admin":
		granted = append(granted, "delete")
		fallthrough
	case "editor":
		granted = append(granted, "write")
		fallthrough
	case "viewer":
		granted = append(granted, "read")
	}
	return granted
}

func main() {
	fmt.Println(permissions("admin"))
	fmt.Println(permissions("viewer"))
}
