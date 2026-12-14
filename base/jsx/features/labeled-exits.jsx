export function findInGrid(grid, target) {
  let foundRow = -1
  let foundColumn = -1
  outer: for (let row = 0; row < grid.length; row += 1) {
    for (let column = 0; column < grid[row].length; column += 1) {
      if (grid[row][column] === target) {
        foundRow = row
        foundColumn = column
        break outer
      }
    }
  }
  return [foundRow, foundColumn]
}
