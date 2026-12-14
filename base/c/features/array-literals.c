#include <stddef.h>
#include <stdio.h>

struct ArraySummary {
    size_t length;
    int first;
    int last;
};

static struct ArraySummary inspectPrimes(void) {
    int primes[] = {2, 3, 5, 7, 11};
    size_t length = sizeof(primes) / sizeof(primes[0]);
    return (struct ArraySummary){length, primes[0], primes[length - 1]};
}

int main(void) {
    struct ArraySummary summary = inspectPrimes();
    printf("(%zu, %d, %d)\n", summary.length, summary.first, summary.last);
    return 0;
}
