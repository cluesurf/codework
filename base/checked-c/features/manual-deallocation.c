#include <stdchecked.h>
#include <stdio.h>
#include <stdlib.h>

int main(void) {
    array_ptr<int> values : count(4) = calloc<int>(4, sizeof(int));
    values[0] = 5; values[1] = 10; values[2] = 15; values[3] = 20;
    int sum = 0;
    for (size_t i = 0; i < 4; i++) {
        sum += values[i];
    }
    free<int>(values);
    values = NULL;
    printf("%d\n", sum);
    return 0;
}
