divmod = (dividend, divisor) ->
  math.floor(dividend / divisor), dividend % divisor

quotient, remainder = divmod 17, 5
print quotient, remainder
