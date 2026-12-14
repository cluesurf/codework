/* DO WHILE checks the condition before entering the loop body */
say halvings(16)
say halvings(1)
exit 0

halvings: procedure
  parse arg value
  steps = 0
  do while value > 1
    value = value % 2
    steps = steps + 1
  end
  return steps
