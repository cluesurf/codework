package main

import (
	"fmt"

	jsonParser "demo/json/parser"
	tomlParser "demo/toml/parser"
)

// Both imported packages declare package parser and export Parse(input string) string.
func main() {
	fmt.Println(jsonParser.Parse("{}"))
	fmt.Println(tomlParser.Parse("a = 1"))
}
