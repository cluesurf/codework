package main

import "core:fmt"

main :: proc() {
	grid := [2][2]int{
		{1, 2},
		{3, 4},
	}
	bias := [2]int{10, 20}
	for &row in grid {
		row += bias
	}
	fmt.println(grid)
}
