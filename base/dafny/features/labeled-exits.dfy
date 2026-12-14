method FindInGrid(grid: seq<seq<int>>, target: int) returns (row: int, col: int)
{
  row, col := -1, -1;
  label outer:
  for r := 0 to |grid| {
    for c := 0 to |grid[r]| {
      if grid[r][c] == target {
        row, col := r, c;
        break outer;
      }
    }
  }
}

method Main() {
  var r1, c1 := FindInGrid([[1, 2, 3], [4, 5, 6]], 5);
  var r2, c2 := FindInGrid([[1, 2], [3, 4]], 9);
  print "(", r1, ", ", c1, ") | (", r2, ", ", c2, ")\n";
}
