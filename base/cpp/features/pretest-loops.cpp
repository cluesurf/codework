#include <iostream>

int halvings(int n) {
    int steps = 0;
    while (n > 1) {
        n /= 2;
        ++steps;
    }
    return steps;
}

int main() {
    std::cout << halvings(16) << ' ' << halvings(1) << '\n';
}
