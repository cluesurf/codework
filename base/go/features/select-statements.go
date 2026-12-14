package main

import "fmt"

func selectReadyChannel() string {
	chA := make(chan string, 1)
	chB := make(chan string, 1)
	chA <- "readyA"
	select {
	case msg := <-chA:
		return msg
	case msg := <-chB:
		return msg
	}
}

func main() {
	fmt.Println(selectReadyChannel())
}
