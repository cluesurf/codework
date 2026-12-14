List<Integer> findInGrid(List<List<Integer>> grid, int target) {
    int foundRow = -1
    int foundColumn = -1
    outer:
    for (int row = 0; row < grid.size(); row++) {
        for (int column = 0; column < grid[row].size(); column++) {
            if (grid[row][column] == target) {
                foundRow = row
                foundColumn = column
                break outer
            }
        }
    }
    return [foundRow, foundColumn]
}

assert findInGrid([[1, 2, 3], [4, 5, 6]], 5) == [1, 1]
assert findInGrid([[1, 2], [3, 4]], 9) == [-1, -1]
println findInGrid([[1, 2, 3], [4, 5, 6]], 5)
