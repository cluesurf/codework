/* INTERPRET parses and evaluates dynamically constructed REXX source */
say evaluate_expression("6 * 7")
say evaluate_expression("10 + 5 * 2")
exit 0

evaluate_expression: procedure
  parse arg expression
  interpret "computed =" expression
  return computed
