export function find(grid: number[][], target: number): [number, number] {
  let foundRow: number = -1;
  let foundCol: number = -1;
  outer: for (let row: number = 0; row < grid.length; row++) {
    for (let col: number = 0; col < grid[row].length; col++) {
      if (grid[row][col] === target) {
        foundRow = row;
        foundCol = col;
        break outer;
      }
    }
  }
  return [foundRow, foundCol];
}

console.log(find([[1, 2, 3], [4, 5, 6]], 5));
console.log(find([[1, 2], [3, 4]], 9));
