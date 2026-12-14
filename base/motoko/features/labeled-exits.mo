func findInGrid(grid : [[Int]], target : Int) : (Int, Int) {
  var found : (Int, Int) = (-1, -1);
  label outer for (row in grid.keys()) {
    for (col in grid[row].keys()) {
      if (grid[row][col] == target) {
        found := (row, col);
        break outer;
      };
    };
  };
  found
};

assert (findInGrid([[1, 2, 3], [4, 5, 6]], 5) == (1, 1));
assert (findInGrid([[1, 2], [3, 4]], 9) == (-1, -1));
