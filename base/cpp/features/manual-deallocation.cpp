#include <iostream>

int main() {
    int* values = new int[4]{5, 10, 15, 20};
    int sum = 0;
    for (int i = 0; i < 4; ++i) sum += values[i];
    delete[] values;
    values = nullptr;
    std::cout << "sum=" << sum << " released=" << std::boolalpha << (values == nullptr) << '\n';
}
