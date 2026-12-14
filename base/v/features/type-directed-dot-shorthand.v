enum Status {
	pending
	ready
	failed
}

fn describe(status Status) string {
	return match status {
		.pending { 'pending' }
		.ready { 'ready' }
		.failed { 'failed' }
	}
}

fn main() {
	println(describe(.ready))
}
