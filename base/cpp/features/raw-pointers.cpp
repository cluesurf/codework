#include <iostream>

int main() {
    int count = 10;
    int* pointer = &count;
    *pointer = 25;
    std::cout << count << '\n';
}
