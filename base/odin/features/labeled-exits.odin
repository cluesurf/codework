package main

import "core:fmt"

find_in_grid :: proc(grid: [2][3]int, target: int) -> (int, int) {
	found_row, found_col := -1, -1
	outer: for row, row_index in grid {
		for cell, col_index in row {
			if cell == target {
				found_row = row_index
				found_col = col_index
				break outer
			}
		}
	}
	return found_row, found_col
}

main :: proc() {
	grid := [2][3]int{{1, 2, 3}, {4, 5, 6}}
	fmt.println(find_in_grid(grid, 5))
	fmt.println(find_in_grid(grid, 9))
}
