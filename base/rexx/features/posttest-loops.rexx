/* DO UNTIL tests its stop condition after running the loop body once */
say count_digits(0)
say count_digits(4096)
exit 0

count_digits: procedure
  parse arg value
  remaining = abs(value)
  digits = 0
  do until remaining = 0
    digits = digits + 1
    remaining = remaining % 10
  end
  return digits
