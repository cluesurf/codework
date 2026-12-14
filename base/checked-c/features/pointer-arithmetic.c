#include <stdchecked.h>
#include <stddef.h>
#include <stdio.h>

int main(void) {
    int values _Checked[4] = { 10, 20, 30, 40 };
    array_ptr<int> ptr : count(4) = values;
    int third = *(ptr + 2);
    ptrdiff_t diff = (ptr + 3) - ptr;
    printf("third=%d diff=%td\n", third, diff);
    return 0;
}
