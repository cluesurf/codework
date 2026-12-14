fn find(grid: &[&[i32]], target: i32) -> (isize, isize) {
    let mut found = (-1, -1);
    'outer: for (r, row) in grid.iter().enumerate() {
        for (c, &cell) in row.iter().enumerate() {
            if cell == target {
                found = (r as isize, c as isize);
                break 'outer;
            }
        }
    }
    found
}

fn main() {
    let grid: &[&[i32]] = &[&[1, 2, 3], &[4, 5, 6]];
    println!("{:?} {:?}", find(grid, 5), find(grid, 9));
}
