fn find_in_grid(grid : Array[Array[Int]], target : Int) -> (Int, Int) {
  outer~: for row = 0; row < grid.length(); row = row + 1 {
    for col = 0; col < grid[row].length(); col = col + 1 {
      if grid[row][col] == target {
        break outer~ (row, col)
      }
    }
  } nobreak {
    (-1, -1)
  }
}

fn main {
  println(find_in_grid([[1, 2, 3], [4, 5, 6]], 5))
  println(find_in_grid([[1, 2], [3, 4]], 9))
}
