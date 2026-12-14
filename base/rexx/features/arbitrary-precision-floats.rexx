/* NUMERIC DIGITS configures arbitrary decimal floating-point precision */
numeric digits 50
say 1 / 7
say decimal_sqrt(2, 50)
exit 0

decimal_sqrt: procedure
  parse arg value, precision
  numeric digits precision + 2
  guess = value / 2
  do 80
    next_guess = (guess + value / guess) / 2
    if next_guess = guess then leave
    guess = next_guess
  end
  numeric digits precision
  return guess + 0
