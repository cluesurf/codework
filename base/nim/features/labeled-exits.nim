proc find(grid: seq[seq[int]], target: int): (int, int) =
  result = (-1, -1)
  block outer:
    for r, row in grid:
      for c, cell in row:
        if cell == target:
          result = (r, c)
          break outer

echo find(@[@[1, 2, 3], @[4, 5, 6]], 5)
echo find(@[@[1, 2], @[3, 4]], 9)
