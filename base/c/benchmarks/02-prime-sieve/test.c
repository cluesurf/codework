#include "code.c"
#include <inttypes.h>
#include <stdio.h>
#include <stdlib.h>

int main(int argc, char **argv) {
    long long limit = 1000000;
    if (argc > 1) {
        limit = strtoll(argv[1], NULL, 10);
    }

    SieveResult res;
    if (sieve_primes(limit, &res) != 0) {
        fprintf(stderr, "Allocation failed\n");
        return 1;
    }

    printf("%" PRIu64 " %" PRIu64 " %" PRIu64 "\n", res.count, res.last_prime, res.sum);
    return 0;
}
