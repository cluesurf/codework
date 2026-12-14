func find(_ grid: [[Int]], target: Int) -> (Int, Int) {
    var found = (-1, -1)
    outer: for (rowIndex, row) in grid.enumerated() {
        for (colIndex, cell) in row.enumerated() {
            if cell == target {
                found = (rowIndex, colIndex)
                break outer
            }
        }
    }
    return found
}

print(find([[1, 2, 3], [4, 5, 6]], target: 5))
print(find([[1, 2], [3, 4]], target: 9))
