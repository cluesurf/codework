SET DECIMALS TO 2
SET FIXED ON

LOCAL sumVal, doubled
sumVal = toMoney(12.50) + toMoney(3.75)
doubled = toMoney(10.00) * 2
? sumVal   && 16.25
? doubled  && 20.00

FUNCTION toMoney(amount)
  ASSERT amount >= 0.00 AND amount <= 1000.00
  RETURN CAST(amount AS N(7, 2))
ENDFUNC
