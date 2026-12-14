#include <stdchecked.h>
#include <stdio.h>

#define DECLARE_COUNTER(name) int counter_##name = 0

int main(void) {
    DECLARE_COUNTER(hits);
    counter_hits += 1;
    printf("%d\n", counter_hits);
    return 0;
}
