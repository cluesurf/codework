OPENQASM 3.0;
include "code.qasm";

uint[32] prime_count = count_primes_up_to_100();
bit verified = (prime_count == 25);
