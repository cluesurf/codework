package main

import "fmt"

func sendAndDrainBuffered() []int {
	ch := make(chan int, 2)
	ch <- 10
	ch <- 20
	return []int{<-ch, <-ch}
}

func main() {
	fmt.Println(sendAndDrainBuffered())
}
