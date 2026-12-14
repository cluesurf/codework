package main

import "fmt"

func formatSummary(entry struct {
	name  string
	score int
}) string {
	return fmt.Sprintf("%s: %d", entry.name, entry.score)
}

func main() {
	entry := struct {
		name  string
		score int
	}{name: "Ada", score: 95}
	fmt.Println(formatSummary(entry))
}
