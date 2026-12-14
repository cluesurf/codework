package main

import (
	_ "embed"
	"fmt"
	"strings"
)

//go:embed version.txt
var versionText string

func main() {
	fmt.Println(strings.TrimSpace(versionText))
}
