package main

import "sort"

type wordCount struct {
	word  string
	count int
}

type frequencyReport struct {
	entries []wordCount
	total   int
	unique  int
}

func countWords(data []byte) frequencyReport {
	counts := make(map[string]int)
	total := 0
	start := -1

	for i := 0; i < len(data); i++ {
		b := data[i]
		if b >= 'A' && b <= 'Z' {
			data[i] = b + 32
			if start < 0 {
				start = i
			}
		} else if b >= 'a' && b <= 'z' {
			if start < 0 {
				start = i
			}
		} else if start >= 0 {
			counts[string(data[start:i])]++
			total++
			start = -1
		}
	}
	if start >= 0 {
		counts[string(data[start:])]++
		total++
	}

	entries := make([]wordCount, 0, len(counts))
	for word, count := range counts {
		entries = append(entries, wordCount{word: word, count: count})
	}

	sort.Slice(entries, func(i, j int) bool {
		if entries[i].count != entries[j].count {
			return entries[i].count > entries[j].count
		}
		return entries[i].word < entries[j].word
	})

	return frequencyReport{
		entries: entries,
		total:   total,
		unique:  len(counts),
	}
}
