package main

import "fmt"

func process(ok1, ok2 bool) string {
	status := "ok"
	if !ok1 {
		status = "err1"
		goto cleanup
	}
	if !ok2 {
		status = "err2"
		goto cleanup
	}
cleanup:
	return status + "+cleaned"
}

func main() {
	fmt.Println(process(true, true))
	fmt.Println(process(false, true))
}
