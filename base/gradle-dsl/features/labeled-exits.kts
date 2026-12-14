fun findInGrid(grid: List<List<Int>>, target: Int): Pair<Int, Int> {
    var found = -1 to -1
    outer@ for (rowIndex in grid.indices) {
        for (columnIndex in grid[rowIndex].indices) {
            if (grid[rowIndex][columnIndex] == target) {
                found = rowIndex to columnIndex
                break@outer
            }
        }
    }
    return found
}

println(findInGrid(listOf(listOf(1, 2, 3), listOf(4, 5, 6)), 5))
println(findInGrid(listOf(listOf(1, 2), listOf(3, 4)), 9))
