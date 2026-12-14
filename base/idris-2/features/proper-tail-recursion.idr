module ProperTailRecursion

sumTo : Integer -> Integer -> Integer
sumTo n acc =
  if n <= 0
    then acc
    else sumTo (n - 1) (acc + n)

sumHundredThousand : Integer
sumHundredThousand = sumTo 100000 0
