/* REXX tracks nesting depth for slash-star block comments */
say active_value()
exit 0

active_value: procedure
  /* Outer disabled block:
     total = 10 + 20
     /* Inner comment around disabled return:
        return total * 2
     */
     return 0
  */
  return 42
