fn select_ready_channel() string {
	channel_a := chan string{cap: 1}
	channel_b := chan string{cap: 1}
	channel_a <- 'readyA'
	mut selected := ''
	select {
		message_a := <-channel_a {
			selected = message_a
		}
		message_b := <-channel_b {
			selected = message_b
		}
	}
	return selected
}

fn main() {
	println(select_ready_channel())
}
