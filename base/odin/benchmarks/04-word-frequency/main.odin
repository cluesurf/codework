package main

import "core:fmt"
import "core:os"
import "core:slice"
import "core:strconv"
import "core:strings"

Entry :: struct {
	word:  string,
	count: int,
}

main :: proc() {
	if len(os.args) < 2 {
		fmt.eprintln("Usage: program <file> [top_n]")
		os.exit(1)
	}

	file_path := os.args[1]
	top_n := 10
	if len(os.args) > 2 {
		if parsed, ok := strconv.parse_int(os.args[2]); ok {
			top_n = parsed
		}
	}

	data, read_err := os.read_entire_file(file_path, context.allocator)
	if read_err != nil {
		fmt.eprintf("Failed to read %s\n", file_path)
		os.exit(1)
	}
	defer delete(data)

	counts := make(map[string]int)
	defer {
		for k in counts {
			delete(k)
		}
		delete(counts)
	}

	total := 0
	buf := make([dynamic]u8, 0, 64)
	defer delete(buf)

	flush_word :: proc(buf: ^[dynamic]u8, counts: ^map[string]int, total: ^int) {
		if len(buf) == 0 {
			return
		}
		word := string(buf[:])
		if prev, exists := counts[word]; exists {
			counts[word] = prev + 1
		} else {
			counts[strings.clone(word)] = 1
		}
		total^ += 1
		clear(buf)
	}

	for b in data {
		if b >= 'A' && b <= 'Z' {
			append(&buf, b + 32)
		} else if b >= 'a' && b <= 'z' {
			append(&buf, b)
		} else {
			flush_word(&buf, &counts, &total)
		}
	}
	flush_word(&buf, &counts, &total)

	entries := make([]Entry, len(counts))
	defer delete(entries)
	idx := 0
	for k, v in counts {
		entries[idx] = Entry{word = k, count = v}
		idx += 1
	}

	slice.sort_by(entries, proc(a, b: Entry) -> bool {
		if a.count != b.count {
			return a.count > b.count
		}
		return a.word < b.word
	})

	limit := top_n
	if limit > len(entries) {
		limit = len(entries)
	}
	for i := 0; i < limit; i += 1 {
		fmt.printf("%s %d\n", entries[i].word, entries[i].count)
	}
	fmt.printf("total %d unique %d\n", total, len(counts))
}
