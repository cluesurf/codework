proc find(grid: [?D] int, target: int): (int, int) {
  var found = (-1, -1);

  label outer for r in D.dim(0) {
    for c in D.dim(1) {
      if grid[r, c] == target {
        found = (r, c);
        break outer;
      }
    }
  }

  return found;
}

const grid: [0..1, 0..2] int = reshape([1, 2, 3, 4, 5, 6], {0..1, 0..2});
assert(find(grid, 5) == (1, 1));
assert(find(grid, 9) == (-1, -1));
writeln(find(grid, 5));
writeln(find(grid, 9));
