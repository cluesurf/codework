#include <stdchecked.h>
#include <stdio.h>

int main(void) {
    int count = 10;
    _Unchecked {
        int *ptr = &count;
        *ptr = 25;
    }
    printf("%d\n", count);
    return 0;
}
