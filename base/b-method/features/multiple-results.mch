MACHINE Division
OPERATIONS
  quotient, remainder <-- divmod(dividend, divisor) =
  PRE dividend : NAT & divisor : NAT1
  THEN
    quotient := dividend / divisor ||
    remainder := dividend mod divisor
  END
END
