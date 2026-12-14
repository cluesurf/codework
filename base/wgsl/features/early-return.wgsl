fn firstEven(nums: array<i32, 5>) -> i32 {
    for (var i = 0u; i < 5u; i = i + 1u) {
        if ((nums[i] % 2) == 0) {
            return nums[i];
        }
    }
    return -1;
}
