export function findInGrid(grid: Array<Array<i32>>, target: i32): Array<i32> {
  let foundRow: i32 = -1;
  let foundColumn: i32 = -1;

  outer: for (let row: i32 = 0; row < grid.length; row++) {
    const cells = grid[row];
    for (let column: i32 = 0; column < cells.length; column++) {
      if (cells[column] == target) {
        foundRow = row;
        foundColumn = column;
        break outer;
      }
    }
  }

  return [foundRow, foundColumn];
}

const hit = findInGrid([[1, 2, 3], [4, 5, 6]], 5);
const miss = findInGrid([[1, 2], [3, 4]], 9);
assert(hit[0] == 1 && hit[1] == 1);
assert(miss[0] == -1 && miss[1] == -1);
