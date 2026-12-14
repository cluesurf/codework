#include <cstddef>
#include <cstdint>
#include <vector>

struct SieveResult {
    int64_t count = 0;
    int64_t lastPrime = 0;
    int64_t sum = 0;
};

static SieveResult sievePrimes(int64_t limit) {
    if (limit < 2) {
        return {};
    }

    std::vector<uint8_t> isPrime(static_cast<size_t>(limit + 1), 1);
    isPrime[0] = 0;
    isPrime[1] = 0;

    for (int64_t p = 2; p * p <= limit; ++p) {
        if (isPrime[static_cast<size_t>(p)]) {
            for (int64_t m = p * p; m <= limit; m += p) {
                isPrime[static_cast<size_t>(m)] = 0;
            }
        }
    }

    SieveResult result;
    for (int64_t i = 2; i <= limit; ++i) {
        if (isPrime[static_cast<size_t>(i)]) {
            ++result.count;
            result.lastPrime = i;
            result.sum += i;
        }
    }
    return result;
}
