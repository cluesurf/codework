/* REXX variables are dynamically typed and accept numbers or text at runtime */
say dynamic_sequence()
exit 0

dynamic_sequence: procedure
  slot = 10
  sum_value = slot + 5
  slot = "ten"
  text_length = length(slot)
  return sum_value text_length
