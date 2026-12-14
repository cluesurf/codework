fun findInGrid(grid: List<List<Int>>, target: Int): Pair<Int, Int> {
    var found = -1 to -1
    outer@ for (row in grid.indices) {
        for (col in grid[row].indices) {
            if (grid[row][col] == target) {
                found = row to col
                break@outer
            }
        }
    }
    return found
}

fun main() {
    println(findInGrid(listOf(listOf(1, 2, 3), listOf(4, 5, 6)), 5))
    println(findInGrid(listOf(listOf(1, 2), listOf(3, 4)), 9))
}
