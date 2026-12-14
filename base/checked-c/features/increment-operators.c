#include <stdchecked.h>
#include <stdio.h>

int main(void) {
    int counter = 5;
    int before = counter++;
    int after = ++counter;
    printf("before=%d after=%d counter=%d\n", before, after, counter);
    return 0;
}
