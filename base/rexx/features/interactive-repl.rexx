/* Interactive REXX session via rexxtry:
   > x = 21
   > say x * 2
   42
*/
inputs.0 = 2
inputs.1 = "x = 21"
inputs.2 = "x * 2"
say run_repl()
exit 0

run_repl: procedure expose inputs.
  last_value = ""
  do index = 1 to inputs.0
    line = inputs.index
    if pos("=", line) > 0 then
      interpret line
    else
      interpret "last_value =" line
  end
  return last_value
