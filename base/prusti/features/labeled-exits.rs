fn find(grid: &[&[i32]], target: i32) -> (i32, i32) {
    let mut found = (-1, -1);
    'outer: for (row_index, row) in grid.iter().enumerate() {
        for (column_index, &cell) in row.iter().enumerate() {
            if cell == target {
                found = (row_index as i32, column_index as i32);
                break 'outer;
            }
        }
    }
    found
}

fn main() {
    assert_eq!(find(&[&[1, 2, 3], &[4, 5, 6]], 5), (1, 1));
    assert_eq!(find(&[&[1, 2], &[3, 4]], 9), (-1, -1));
}
