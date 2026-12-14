package main

import "fmt"

func safeCall(triggerPanic bool) (status string) {
	defer func() {
		if recovered := recover(); recovered != nil {
			status = fmt.Sprintf("recovered: %v", recovered)
		}
	}()
	if triggerPanic {
		panic("boom")
	}
	return "ok"
}

func main() {
	fmt.Println(safeCall(false))
	fmt.Println(safeCall(true))
}
