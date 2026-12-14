#include <iostream>

void swap_values(int& left, int& right) {
    int saved = left;
    left = right;
    right = saved;
}

int main() {
    int alpha = 10;
    int beta = 25;
    swap_values(alpha, beta);
    std::cout << alpha << ' ' << beta << '\n';
}
