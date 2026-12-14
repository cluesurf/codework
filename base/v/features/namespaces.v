module main

// Module csv defines pub fn format(items []string) string joining with ','.
// Module tsv defines pub fn format(items []string) string joining with '\t'.
import csv
import tsv

fn main() {
	items := ['a', 'b']
	println(csv.format(items))
	println(tsv.format(items))
}
