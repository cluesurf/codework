export function findInGrid(
  grid: readonly (readonly number[])[],
  target: number,
): [number, number] {
  let found: [number, number] = [-1, -1]
  outer: for (let row = 0; row < grid.length; row += 1) {
    const line = grid[row]
    for (let column = 0; column < line.length; column += 1) {
      if (line[column] === target) {
        found = [row, column]
        break outer
      }
    }
  }
  return found
}

console.log(findInGrid([[1, 2, 3], [4, 5, 6]], 5))
console.log(findInGrid([[1, 2], [3, 4]], 9))
