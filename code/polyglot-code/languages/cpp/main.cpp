#include <iostream>

long fact(int n) { return n <= 1 ? 1 : n * fact(n - 1); }

int main() {
    std::cout << "Hello, World! - Rayyan Anwar\n";
    std::cout << "Fibonacci(10):";
    long a = 0, b = 1;
    for (int i = 0; i < 10; i++) {
        std::cout << ' ' << a;
        long t = a + b; a = b; b = t;
    }
    std::cout << "\nFactorial(5): " << fact(5) << '\n';
    return 0;
}
