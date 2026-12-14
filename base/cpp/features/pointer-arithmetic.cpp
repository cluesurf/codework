#include <iostream>

int main() {
    int values[] = {10, 20, 30, 40};
    int* ptr = values;
    std::cout << *(ptr + 2) << ' ' << ((ptr + 3) - ptr) << '\n';
}
