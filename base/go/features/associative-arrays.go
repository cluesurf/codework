package main

import "fmt"

func main() {
	scores := map[string]int{
		"ada": 95,
		"lin": 88,
		"sam": 91,
	}
	scores["lin"] = 92
	fmt.Println(scores["lin"], scores["ada"])
}
