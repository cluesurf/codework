package main

import "fmt"

func main() {
	ports := map[string]int{
		"http":  80,
		"https": 443,
		"ssh":   22,
	}
	fmt.Println(ports["https"], ports["ssh"])
}
