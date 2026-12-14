#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>

int main(int argc, char** argv) {
    int64_t limit = argc > 1 ? std::strtoll(argv[1], nullptr, 10) : 1000000;
    if (limit < 2) {
        std::cout << "0 0 0\n";
        return 0;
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

    int64_t count = 0;
    int64_t lastPrime = 0;
    int64_t sum = 0;

    for (int64_t i = 2; i <= limit; ++i) {
        if (isPrime[static_cast<size_t>(i)]) {
            ++count;
            lastPrime = i;
            sum += i;
        }
    }

    std::cout << count << ' ' << lastPrime << ' ' << sum << '\n';
    return 0;
}
