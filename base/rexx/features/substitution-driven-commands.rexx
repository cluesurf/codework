/* Unrecognized clauses expand variables and dispatch to the host shell */
say run_math("expr", "+")
say run_math("expr", "*")
exit 0

run_math: procedure
  parse arg command_name, operator_token
  if operator_token = "*" then operator_token = "\*"
  address system command_name 6 operator_token 7 with output stem out.
  if out.0 > 0 then return strip(out.1)
  return ""
