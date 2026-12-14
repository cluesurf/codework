NB. Complex literals use j between real and imaginary parts (3j4, 1j_2).
first =: 3j4
second =: 1j_2

sum =: first + second      NB. 4j2
product =: first * second  NB. 11j_2
magnitude =: | first       NB. 5

ok =: (sum = 4j2) *. (product = 11j_2) *. (magnitude = 5)
