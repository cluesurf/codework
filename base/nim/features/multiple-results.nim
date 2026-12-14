proc divmod(dividend, divisor: int): tuple[quotient, remainder: int] =
  (dividend div divisor, dividend mod divisor)

let (quotient, remainder) = divmod(17, 5)
echo quotient, " ", remainder
