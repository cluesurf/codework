#include <iostream>

consteval unsigned long long factorial(unsigned int n) {
    unsigned long long product = 1;
    for (unsigned int i = 2; i <= n; ++i) {
        product *= i;
    }
    return product;
}

constexpr unsigned long long FACT_6 = factorial(6);
static_assert(FACT_6 == 720);

int main() {
    std::cout << FACT_6 << '\n';
}
