/* ooREXX supports labeled DO loops exited directly via LEAVE outer */
grid.1 = "1 2 3"
grid.2 = "4 5 6"
say find_in_grid(5)
say find_in_grid(9)
exit 0

find_in_grid: procedure expose grid.
  parse arg target
  found_row = -1
  found_column = -1
  do label outer row = 1 to 2
    do column = 1 to words(grid.row)
      if word(grid.row, column) = target then do
        found_row = row - 1
        found_column = column - 1
        leave outer
      end
    end
  end
  return found_row found_column
