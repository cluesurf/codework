findCell(grid: array of array of int, target: int): (int, int) {
    found := (-1, -1);
outer:
    for (r := 0; r < len grid; r++) {
        for (c := 0; c < len grid[r]; c++) {
            if (grid[r][c] == target) {
                found = (r, c);
                break outer;
            }
        }
    }
    return found;
}
