package main

import "fmt"

func runWithTrace() (trace []string) {
	trace = append(trace, "open")
	defer func() {
		trace = append(trace, "close")
	}()
	trace = append(trace, "work")
	return trace
}

func main() {
	fmt.Println(runWithTrace())
}
