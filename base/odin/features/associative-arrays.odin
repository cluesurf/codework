package main

import "core:fmt"

main :: proc() {
	scores := make(map[string]int)
	defer delete(scores)
	scores["ada"] = 95
	scores["lin"] = 88
	scores["sam"] = 91
	scores["lin"] = 92
	fmt.println("lin:", scores["lin"], "ada:", scores["ada"])
}
