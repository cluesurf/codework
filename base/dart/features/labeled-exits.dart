(int, int) findInGrid(List<List<int>> grid, int target) {
  var foundRow = -1;
  var foundColumn = -1;
  outer:
  for (var row = 0; row < grid.length; row++) {
    for (var column = 0; column < grid[row].length; column++) {
      if (grid[row][column] == target) {
        foundRow = row;
        foundColumn = column;
        break outer;
      }
    }
  }
  return (foundRow, foundColumn);
}

void main() {
  print(findInGrid([[1, 2, 3], [4, 5, 6]], 5));
  print(findInGrid([[1, 2], [3, 4]], 9));
}
