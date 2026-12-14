#include <stdio.h>

int main(void) {
    const int port = 8080;
    const int nextPort = port + 1;
    // port = 9090; // Compile-time error: cannot assign to const-qualified variable.
    printf("port=%d nextPort=%d\n", port, nextPort);
    return 0;
}
