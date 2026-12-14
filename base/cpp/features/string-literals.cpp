#include <iostream>
#include <string>

int main() {
    std::string greeting = "Hello, \"world\"\n";
    std::cout << greeting;
    std::cout << "length=" << greeting.size() << '\n';
}
