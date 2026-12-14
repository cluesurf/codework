#include <stdint.h>
#include <stdio.h>

extern int32_t abs(int32_t value);

int main(void) {
    printf("%d %d\n", abs(-42), abs(17));
    return 0;
}
