module main

import os

fn main() {
	mut requested := 14
	if os.args.len > 1 {
		requested = os.args[1].int()
	}

	for line in run_binary_trees(requested) {
		println(line)
	}
}
