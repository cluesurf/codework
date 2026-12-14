// Build static binary (Linux/musl): cc -O2 -static single-static-binary-distribution.c -o hello
// Verify zero shared libraries: ldd ./hello && ./hello
#include <stdio.h>

int main(void) {
    puts("Hello, Ada!");
    return 0;
}
