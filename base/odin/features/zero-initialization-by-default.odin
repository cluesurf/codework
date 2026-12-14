package main

import "core:fmt"

Metrics :: struct {
	count:  int,
	ratio:  f64,
	active: bool,
	label:  string,
}

main :: proc() {
	metrics: Metrics
	fmt.printf("count=%d ratio=%.1f active=%v label=%q\n", metrics.count, metrics.ratio, metrics.active, metrics.label)
}
