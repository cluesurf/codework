module main

import os

fn main() {
	if os.args.len < 2 {
		eprintln('Usage: program <input_file> [top_n]')
		exit(1)
	}

	file_path := os.args[1]
	mut top_n := 10
	if os.args.len > 2 {
		parsed := os.args[2].int()
		top_n = if parsed > 0 { parsed } else { 0 }
	}

	data := os.read_bytes(file_path) or {
		eprintln('Failed to open ${file_path}')
		exit(1)
	}

	res := count_word_frequencies(data, top_n)
	for entry in res.top_entries {
		println('${entry.word} ${entry.count}')
	}
	println('total ${res.total} unique ${res.unique}')
}
