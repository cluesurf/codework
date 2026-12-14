use vstd::prelude::*;

verus! {

pub fn find_in_grid(grid: &[[i32; 3]; 2], target: i32) -> (coords: (i32, i32))
    ensures
        coords.0 >= 0 ==> (0 <= coords.0 < 2 && 0 <= coords.1 < 3 && grid@[coords.0 as int]@[coords.1 as int] == target),
{
    let mut found: (i32, i32) = (-1, -1);
    let mut row: usize = 0;
    'outer: while row < 2
        invariant
            0 <= row <= 2,
            found == (-1i32, -1i32),
        decreases 2 - row,
    {
        let mut col: usize = 0;
        while col < 3
            invariant
                0 <= row < 2,
                0 <= col <= 3,
                found == (-1i32, -1i32),
            decreases 3 - col,
        {
            if grid[row][col] == target {
                found = (row as i32, col as i32);
                break 'outer;
            }
            col = col + 1;
        }
        row = row + 1;
    }
    found
}

} // verus!

fn main() {
    let grid = [[1, 2, 3], [4, 5, 6]];
    assert_eq!(find_in_grid(&grid, 5), (1, 1));
    assert_eq!(find_in_grid(&grid, 9), (-1, -1));
}
