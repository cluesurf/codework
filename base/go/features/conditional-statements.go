package main

import "fmt"

func recordSign(n int, log *[]string) {
	if n > 0 {
		*log = append(*log, "pos")
	} else if n == 0 {
		*log = append(*log, "zero")
	} else {
		*log = append(*log, "neg")
	}
}

func main() {
	var log []string
	recordSign(4, &log)
	recordSign(0, &log)
	recordSign(-9, &log)
	fmt.Println(log)
}
