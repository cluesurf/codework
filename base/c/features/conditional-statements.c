#include <stdio.h>

static void record_sign(int n, const char *log[], int *count) {
    if (n > 0) {
        log[(*count)++] = "pos";
    } else if (n == 0) {
        log[(*count)++] = "zero";
    } else {
        log[(*count)++] = "neg";
    }
}

int main(void) {
    const char *log[3];
    int count = 0;
    record_sign(4, log, &count);
    record_sign(0, log, &count);
    record_sign(-9, log, &count);
    printf("%s %s %s\n", log[0], log[1], log[2]);
    return 0;
}
