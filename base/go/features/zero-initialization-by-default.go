package main

import "fmt"

type Metrics struct {
	count  int
	ratio  float64
	active bool
	label  string
}

func main() {
	var metrics Metrics
	fmt.Printf("%d %.1f %t %q\n", metrics.count, metrics.ratio, metrics.active, metrics.label)
}
