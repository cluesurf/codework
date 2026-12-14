#include <stdbool.h>
#include <stdio.h>

int main(void) {
    int binary = 0b101010;
    int octal = 052;
    int hexadecimal = 0x2A;
    bool all_equal = (binary == 42 && octal == 42 && hexadecimal == 42);
    printf("%d %d %d (%s)\n", binary, octal, hexadecimal, all_equal ? "true" : "false");
    return 0;
}
