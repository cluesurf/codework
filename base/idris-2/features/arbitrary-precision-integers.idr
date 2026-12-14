module ArbitraryPrecisionIntegers

powInt : Integer -> Nat -> Integer
powInt _ Z = 1
powInt base (S k) = base * powInt base k

factorial : Integer -> Integer
factorial n =
  if n <= 1
    then 1
    else n * factorial (n - 1)

twoToHundred : Integer
twoToHundred = powInt 2 100

factorialThirty : Integer
factorialThirty = factorial 30
