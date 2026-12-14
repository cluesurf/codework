#include <cstdint>
#include <iostream>

std::uint64_t addAsm(std::uint64_t a, std::uint64_t b) {
    std::uint64_t result = a;
#if defined(__aarch64__)
    asm("add %0, %1, %2" : "=r"(result) : "r"(a), "r"(b));
#elif defined(__x86_64__)
    asm("add %1, %0" : "+r"(result) : "r"(b));
#else
    result = a + b;
#endif
    return result;
}

int main() {
    std::cout << addAsm(19, 23) << '\n';
}
