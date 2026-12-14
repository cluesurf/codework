#include <stdio.h>
#include <stdlib.h>

int main(void) {
    int *values = malloc(4 * sizeof(int));
    if (!values) return 1;
    int sum = 0;
    for (int i = 0; i < 4; i++) {
        values[i] = (i + 1) * 5;
        sum += values[i];
    }
    free(values);
    values = NULL;
    printf("%d\n", sum);
    return 0;
}
