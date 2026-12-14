/* REXX integer division (%) truncates toward zero; adjust for floor division */
say "trunc(-7, 2) =" (-7 % 2)
say "floor(7, 2)  =" floor_div(7, 2)
say "floor(-7, 2) =" floor_div(-7, 2)
say "floor(-7,-2) =" floor_div(-7, -2)
exit 0

floor_div: procedure
  parse arg left_value, right_value
  quotient = left_value % right_value
  remainder = left_value // right_value
  if remainder \= 0 & ((left_value < 0) && (right_value < 0)) then
    quotient = quotient - 1
  return quotient
