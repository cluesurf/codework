module main

pub struct WordEntry {
pub:
	word  string
	count u64
}

pub struct WordFrequencyResult {
pub:
	top_entries []WordEntry
	total       u64
	unique      int
}

pub fn count_word_frequencies(data []u8, top_n int) WordFrequencyResult {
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

	limit := if top_n < 0 { 0 } else if top_n < entries.len { top_n } else { entries.len }
	return WordFrequencyResult{
		top_entries: entries[..limit]
		total: total
		unique: counts.len
	}
}
