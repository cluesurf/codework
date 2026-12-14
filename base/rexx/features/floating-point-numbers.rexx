/* REXX computes decimal floats and traps zero division via SYNTAX */
numeric digits 17
say circle_area(2.5)
say safe_divide(1.0, 0.0)
say safe_divide(0.0, 0.0)
exit 0

circle_area: procedure
  parse arg radius
  return 3.141592653589793 * radius * radius

safe_divide: procedure
  parse arg numerator, denominator
  signal on syntax name divide_error
  return numerator / denominator
divide_error:
  return "SYNTAX_ERROR"
