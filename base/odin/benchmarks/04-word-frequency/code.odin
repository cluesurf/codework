package main

import "core:slice"
import "core:strings"

Entry :: struct {
	word:  string,
	count: int,
}

Frequency_Result :: struct {
	entries: []Entry,
	total:   int,
	unique:  int,
}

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

count_words :: proc(data: []u8) -> Frequency_Result {
	counts := make(map[string]int)
	defer delete(counts)

	total := 0
	buf := make([dynamic]u8, 0, 64)
	defer delete(buf)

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

	return Frequency_Result{entries = entries, total = total, unique = len(entries)}
}
