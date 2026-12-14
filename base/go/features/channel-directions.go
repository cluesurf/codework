package main

import "fmt"

func produce(sendOnly chan<- int, value int) {
	sendOnly <- value
}

func consume(recvOnly <-chan int) int {
	return <-recvOnly
}

func main() {
	ch := make(chan int, 1)
	produce(ch, 42)
	fmt.Println(consume(ch))
}
