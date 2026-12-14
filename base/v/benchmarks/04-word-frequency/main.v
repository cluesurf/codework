module main

import os

struct WordEntry {
	word  string
	count u64
}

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

	mut counts := map[string]u64{}
	mut word_buf := []u8{cap: 128}
	mut total := u64(0)

	for b in data {
		if b >= `A` && b <= `Z` {
			word_buf << u8(b + 32)
		} else if b >= `a` && b <= `z` {
			word_buf << b
		} else if word_buf.len > 0 {
			key := word_buf.bytestr()
			if key in counts {
				counts[key]++
			} else {
				counts[key.clone()] = 1
			}
			total++
			word_buf.clear()
		}
	}
	if word_buf.len > 0 {
		key := word_buf.bytestr()
		if key in counts {
			counts[key]++
		} else {
			counts[key.clone()] = 1
		}
		total++
	}

	mut entries := []WordEntry{cap: counts.len}
	for word, count in counts {
		entries << WordEntry{
			word: word
			count: count
		}
	}

	entries.sort_with_compare(fn (a &WordEntry, b &WordEntry) int {
		if a.count != b.count {
			return if a.count > b.count { -1 } else { 1 }
		}
		if a.word < b.word {
			return -1
		}
		if a.word > b.word {
			return 1
		}
		return 0
	})

	print_count := if top_n < entries.len { top_n } else { entries.len }
	for i in 0 .. print_count {
		println('${entries[i].word} ${entries[i].count}')
	}
	println('total ${total} unique ${counts.len}')
}
