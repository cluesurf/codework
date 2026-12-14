-- Line comments begin with -- and run to the end of the line
say double_value(6)
say double_value(-3)
exit 0

-- Multiply the given number by two
double_value: procedure
  parse arg value
  return value * 2  -- scale input by 2
