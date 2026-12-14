package main

import "fmt"

type Labeled interface {
	Label() string
}

type Product struct {
	label string
	price int
}

func (p Product) Label() string { return p.label }

func printLabel(item Labeled) string {
	return "Label is " + item.Label()
}

func main() {
	fmt.Println(printLabel(Product{label: "Tea", price: 5}))
}
