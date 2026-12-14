#include <stdchecked.h>
#include <stdio.h>

int first_even(array_ptr<const int> nums : count(len), size_t len) _Checked {
    for (size_t i = 0; i < len; i++) {
        if (nums[i] % 2 == 0) {
            return nums[i];
        }
    }
    return -1;
}

int main(void) {
    int values _Checked[4] = { 3, 7, 8, 12 };
    printf("%d\n", first_even(values, 4));
    return 0;
}
