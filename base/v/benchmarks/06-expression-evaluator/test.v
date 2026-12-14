module main

import os

fn main() {
	if os.args.len < 2 {
		eprintln('Usage: program <input_file>')
		exit(1)
	}

	content := os.read_file(os.args[1]) or {
		eprintln('Failed to open ${os.args[1]}')
		exit(1)
	}

	for line in evaluate_content(content) {
		println(line)
	}
}
