#include <stddef.h>
#include <stdio.h>

int main(void) {
    int values[] = {10, 20, 30, 40};
    int *ptr = &values[0];
    int third = *(ptr + 2);
    ptrdiff_t span = (ptr + 3) - ptr;
    printf("%d %td\n", third, span);
    return 0;
}
