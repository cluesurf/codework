|| Integral num values grow automatically to arbitrary precision
big_power :: num
big_power = 2 ^ 100

factorial :: num -> num
factorial 0 = 1
factorial n = n * factorial (n - 1)

fact30 :: num
fact30 = factorial 30
