#version 3.7;
#declare Primes = array[5] { 2, 3, 5, 7, 11 };
#declare Len = dimension_size(Primes, 1);
#debug concat(str(Len, 0, 0), " ", str(Primes[0], 0, 0), " ", str(Primes[Len - 1], 0, 0), "\n")
