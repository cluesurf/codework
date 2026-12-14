#include "code.cpp"
#include <cstdint>
#include <cstdlib>
#include <iostream>

int main(int argc, char** argv) {
    int64_t limit = argc > 1 ? std::strtoll(argv[1], nullptr, 10) : 1000000;
    SieveResult result = sievePrimes(limit);
    std::cout << result.count << ' ' << result.lastPrime << ' ' << result.sum << '\n';
    return 0;
}
