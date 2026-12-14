/* Counted DO loops step an index over an inclusive numeric range */
say sum_squares(1, 5)
say sum_squares(1, 3)
exit 0

sum_squares: procedure
  parse arg start_value, end_value
  total = 0
  do index = start_value to end_value by 1
    total = total + index * index
  end
  return total
