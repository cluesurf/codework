package main

import "fmt"

// AddTax returns price increased by the given fractional tax rate.
// Inspect docs with: go doc AddTax
func AddTax(price, rate float64) float64 {
	return price * (1 + rate)
}

func main() {
	fmt.Printf("%.2f\n", AddTax(100, 0.08))
}
