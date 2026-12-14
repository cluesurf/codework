#include <stdchecked.h>
#include <stdio.h>

int read_unchecked(const int *items, size_t index) _Checked {
    int result = 0;
    _Unchecked {
        result = items[index];
    }
    return result;
}

int main(void) {
    int items[3] = { 10, 20, 30 };
    printf("%d\n", read_unchecked(items, 2));
    return 0;
}
