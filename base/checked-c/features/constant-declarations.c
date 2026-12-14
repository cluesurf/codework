#include <stdchecked.h>
#include <stdio.h>

enum { MAX_RETRIES = 3 };

int total_attempts(int extra) _Checked {
    return MAX_RETRIES + extra;
}

int main(void) {
    printf("%d\n", total_attempts(2));
    return 0;
}
