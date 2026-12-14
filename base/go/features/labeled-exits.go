package main

import "fmt"

func findInGrid(grid [][]int, target int) (int, int) {
	foundRow, foundColumn := -1, -1
outer:
	for row, line := range grid {
		for column, cell := range line {
			if cell == target {
				foundRow, foundColumn = row, column
				break outer
			}
		}
	}
	return foundRow, foundColumn
}

func main() {
	fmt.Println(findInGrid([][]int{{1, 2, 3}, {4, 5, 6}}, 5))
	fmt.Println(findInGrid([][]int{{1, 2}, {3, 4}}, 9))
}
