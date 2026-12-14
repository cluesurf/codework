#include <stdio.h>

long fact(int n) { return n <= 1 ? 1 : n * fact(n - 1); }

int main(void) {
    printf("Hello, World! - Rayyan Anwar\n");
    printf("Fibonacci(10):");
    long a = 0, b = 1;
    for (int i = 0; i < 10; i++) {
        printf(" %ld", a);
        long t = a + b; a = b; b = t;
    }
    printf("\nFactorial(5): %ld\n", fact(5));
    return 0;
}
