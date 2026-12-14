first_even(nums: array of int): int {
    for (i := 0; i < len nums; i++) {
        if (nums[i] % 2 == 0) {
            return nums[i];
        }
    }
    return -1;
}
