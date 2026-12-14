fn send_value(channel chan int, value int) {
	channel <- value
}

fn main() {
	channel := chan int{}
	worker := spawn send_value(channel, 21)
	received := <-channel
	worker.wait()
	println(received * 2)
}
