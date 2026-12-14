#include <stdchecked.h>
#include <stdbool.h>
#include <stdio.h>

int main(void) {
    int bin = 0b101010;
    int oct = 052;
    int hex = 0x2A;
    bool equal = (bin == 42) && (oct == 42) && (hex == 42);
    printf("%d %d %d equal=%d\n", bin, oct, hex, equal);
    return 0;
}
