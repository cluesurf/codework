package main

import "fmt"

func main() {
	ch := make(chan string)
	go func() {
		ch <- "ping"
	}()
	message := <-ch
	fmt.Println(message)
}
