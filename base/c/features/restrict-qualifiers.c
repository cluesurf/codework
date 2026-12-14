#include <stdio.h>

static void add_scaled(
    int *restrict output,
    const int *restrict input,
    int scale,
    int length
) {
    for (int i = 0; i < length; i++) {
        output[i] += input[i] * scale;
    }
}

int main(void) {
    int output[] = {1, 2, 3, 4};
    const int input[] = {5, 10, 15, 20};
    add_scaled(output, input, 2, 4);
    printf("[%d, %d, %d, %d]\n", output[0], output[1], output[2], output[3]);
    return 0;
}
