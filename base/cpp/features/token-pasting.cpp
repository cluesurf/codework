#include <iostream>

#define DECLARE_COUNTER(name) int counter_##name = 0

int main() {
    DECLARE_COUNTER(hits);
    counter_hits += 1;
    std::cout << counter_hits << '\n';
}
