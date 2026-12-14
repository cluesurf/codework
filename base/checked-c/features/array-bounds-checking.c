#include <stdchecked.h>
#include <stdio.h>

int read_at(array_ptr<const int> nums : count(len), size_t len, size_t index) _Checked {
    return nums[index];
}

int main(void) {
    int nums _Checked[3] = { 10, 20, 30 };
    printf("valid=%d\n", read_at(nums, 3, 2));
    // read_at(nums, 3, 5) traps at runtime via Checked C bounds check
    return 0;
}
