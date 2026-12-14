/* REXX provides binary ('00101010'b) and hexadecimal ('2A'x) literals */
from_binary = c2d('00101010'b)
from_octal = octal_to_decimal('52')
from_hex = c2d('2A'x)

say from_binary from_octal from_hex
say (from_binary = 42 & from_octal = 42 & from_hex = 42)
exit 0

octal_to_decimal: procedure
  parse arg digits
  total = 0
  do index = 1 to length(digits)
    total = total * 8 + substr(digits, index, 1)
  end
  return total
