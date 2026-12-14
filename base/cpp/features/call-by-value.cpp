#include <iostream>

int addTenLocally(int amount) {
    amount = amount + 10;
    return amount;
}

int main() {
    int price = 50;
    int updated = addTenLocally(price);
    std::cout << "returned=" << updated << " caller=" << price << '\n';

    int zeroPrice = 0;
    std::cout << "returned=" << addTenLocally(zeroPrice) << " caller=" << zeroPrice << '\n';
}
