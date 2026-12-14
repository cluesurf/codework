fn record_work(mut trace []string) {
	trace << 'open'
	defer {
		trace << 'close'
	}
	trace << 'work'
}

fn run_with_trace() []string {
	mut trace := []string{}
	record_work(mut trace)
	return trace
}

fn main() {
	println(run_with_trace())
}
