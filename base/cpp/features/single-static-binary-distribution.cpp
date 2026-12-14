// Build a fully static Linux executable and verify zero shared-library dependencies:
// g++ -std=c++20 -O2 -static hello.cpp -o hello && ldd ./hello
#include <iostream>

int main() {
    std::cout << "Hello, Ada!\n";
}
