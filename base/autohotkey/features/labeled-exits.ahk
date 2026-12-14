#Requires AutoHotkey v2.0

FindCell(grid, target) {
    found := [0, 0]
    outer:
    for rowIndex, row in grid {
        for colIndex, cell in row {
            if cell = target {
                found := [rowIndex, colIndex]
                break outer
            }
        }
    }
    return found
}

coords := FindCell([[1, 2, 3], [4, 5, 6]], 5) ; [2, 2]
