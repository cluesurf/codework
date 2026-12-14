/* NUMERIC DIGITS lets REXX integers grow far beyond 64 bits */
numeric digits 50
say 2 ** 100
say factorial(30)
exit 0

factorial: procedure
  parse arg limit
  product = 1
  do factor = 2 to limit
    product = product * factor
  end
  return product
