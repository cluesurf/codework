/* ITERATE skips the remainder of the loop body and starts the next pass */
say sum_positive("3 -1 4 -2 5")
say sum_positive("-5 -1")
exit 0

sum_positive: procedure
  parse arg items
  total = 0
  do index = 1 to words(items)
    value = word(items, index)
    if value < 0 then iterate
    total = total + value
  end
  return total
