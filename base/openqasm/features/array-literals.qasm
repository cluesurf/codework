OPENQASM 3.0;

array[int[32], 5] primes = {2, 3, 5, 7, 11};

uint[32] count = sizeof(primes);
int[32] first = primes[0];
int[32] last = primes[4];
