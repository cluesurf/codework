#version 460 core

ivec3 inspectPrimes() {
    int primes[5] = int[5](2, 3, 5, 7, 11);
    int count = primes.length();
    return ivec3(count, primes[0], primes[count - 1]); // (5, 2, 11)
}
