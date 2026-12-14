#include <stdchecked.h>
#include <stdio.h>

int sum_positive(array_ptr<const int> items : count(len), size_t len) _Checked {
    int total = 0;
    for (size_t i = 0; i < len; i++) {
        if (items[i] < 0) {
            continue;
        }
        total += items[i];
    }
    return total;
}

int main(void) {
    int items _Checked[5] = { 3, -1, 4, -2, 5 };
    printf("%d\n", sum_positive(items, 5));
    return 0;
}
