#include <iostream>
#include <string>

std::string logHere() {
    return std::string(__FILE__) + ":" + std::to_string(__LINE__);
}

int main() {
    std::cout << logHere() << '\n';
}
