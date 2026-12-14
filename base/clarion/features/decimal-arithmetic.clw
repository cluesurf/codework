  PROGRAM
  MAP
  END
sumDec   DECIMAL(9,2)
priceDec DECIMAL(9,2)
isExact  BOOL

  CODE
  sumDec = 0.1 + 0.2
  priceDec = 19.99 * 3
  isExact = CHOOSE(sumDec = 0.3, TRUE, FALSE)
  MESSAGE('exact=' & isExact & ' total=' & priceDec)
