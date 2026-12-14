function findInGrid(grid, target) {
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

console.log(findInGrid([[1, 2, 3], [4, 5, 6]], 5))
console.log(findInGrid([[1, 2], [3, 4]], 9))
