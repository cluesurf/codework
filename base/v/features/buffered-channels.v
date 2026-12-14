fn send_and_drain_buffered() []int {
	channel := chan int{cap: 2}
	channel <- 10
	channel <- 20
	first := <-channel
	second := <-channel
	return [first, second]
}

fn main() {
	println(send_and_drain_buffered())
}
