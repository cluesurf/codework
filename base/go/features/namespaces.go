package main

import (
	"demo/csv"
	"demo/tsv"
	"fmt"
)

// Package demo/csv defines Format(items []string) string joining with ",".
// Package demo/tsv defines Format(items []string) string joining with "\t".
func main() {
	items := []string{"a", "b"}
	fmt.Println(csv.Format(items))
	fmt.Println(tsv.Format(items))
}
