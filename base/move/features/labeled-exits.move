module demo::labeled_exits {
    use std::vector;

    public fun find_in_grid(grid: &vector<vector<u64>>, target: u64): (i64, i64) {
        let mut found_row: i64 = -1;
        let mut found_col: i64 = -1;
        let mut r = 0;
        let rows = vector::length(grid);
        'outer: while (r < rows) {
            let row = &grid[r];
            let mut c = 0;
            let cols = vector::length(row);
            while (c < cols) {
                if (row[c] == target) {
                    found_row = (r as i64);
                    found_col = (c as i64);
                    break 'outer
                };
                c = c + 1;
            };
            r = r + 1;
        };
        (found_row, found_col)
    }

    #[test]
    fun test_labeled_exits() {
        let grid = vector[vector[1, 2, 3], vector[4, 5, 6]];
        let (r1, c1) = find_in_grid(&grid, 5);
        assert!(r1 == 1 && c1 == 1, 0);
        let (r2, c2) = find_in_grid(&grid, 9);
        assert!(r2 == -1 && c2 == -1, 1);
    }
}
