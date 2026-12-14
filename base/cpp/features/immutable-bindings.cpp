#include <iostream>

int main() {
    const int port = 8080;
    const int nextPort = port + 1;
    // port = 9090; // compile error: cannot assign to const-qualified variable
    std::cout << port << " -> " << nextPort << '\n';
}
