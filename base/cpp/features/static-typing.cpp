#include <iostream>

int line_total(int unit_price, int quantity) {
    return unit_price * quantity;
}

int main() {
    int total = line_total(15, 3);
    std::cout << total << '\n';
}
