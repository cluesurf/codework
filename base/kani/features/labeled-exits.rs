fn find(grid: &[[i32; 3]; 2], target: i32) -> (isize, isize) {
    let mut found = (-1, -1);
    'outer: for (row, line) in grid.iter().enumerate() {
        for (column, &cell) in line.iter().enumerate() {
            if cell == target {
                found = (row as isize, column as isize);
                break 'outer;
            }
        }
    }
    found
}

#[kani::proof]
#[kani::unwind(5)]
fn verify_labeled_exits() {
    let grid = [[1, 2, 3], [4, 5, 6]];
    assert_eq!(find(&grid, 5), (1, 1));
    assert_eq!(find(&grid, 9), (-1, -1));
}
