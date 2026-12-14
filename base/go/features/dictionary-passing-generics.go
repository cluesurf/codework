package main

import (
	"fmt"
	"strconv"
)

type Showable interface{ Show() string }
type IntValue int
type BoolValue bool

func (v IntValue) Show() string  { return strconv.Itoa(int(v)) }
func (v BoolValue) Show() string { return strconv.FormatBool(bool(v)) }

func renderTwice[T Showable](item T) string {
	text := item.Show()
	return text + ", " + text
}

func main() {
	fmt.Println(renderTwice(IntValue(7)))
	fmt.Println(renderTwice(BoolValue(true)))
}
