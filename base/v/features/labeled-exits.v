fn find_in_grid(grid [][]int, target int) (int, int) {
	mut found_row := -1
	mut found_column := -1
	outer: for row_index, row in grid {
		for column_index, cell in row {
			if cell == target {
				found_row = row_index
				found_column = column_index
				break outer
			}
		}
	}
	return found_row, found_column
}

fn main() {
	row, column := find_in_grid([[1, 2, 3], [4, 5, 6]], 5)
	println('(${row}, ${column})')
	miss_row, miss_column := find_in_grid([[1, 2], [3, 4]], 9)
	println('(${miss_row}, ${miss_column})')
}
