#include <stdchecked.h>
#include <stdio.h>

int main(void) {
    int total = 10;
    int inner_total = 0;
    _Checked {
        int total = 25;
        inner_total = total;
    }
    printf("(%d, %d)\n", inner_total, total);
    return 0;
}
