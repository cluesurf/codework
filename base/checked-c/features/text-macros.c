#include <stdchecked.h>
#include <stdio.h>

#define MAX_VALUE(a, b) (((a) > (b)) ? (a) : (b))

int main(void) {
    int first = MAX_VALUE(10, 25);
    int second = MAX_VALUE(3 + 4, 6);
    printf("%d %d\n", first, second);
    return 0;
}
