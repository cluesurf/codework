#include <cstdio>

int main() {
    const int port = 8080;
    const int nextPort = port + 1;
    // port = 9090; // Compile error: assignment of read-only variable 'port'
    std::printf("%d %d\n", port, nextPort);
}
