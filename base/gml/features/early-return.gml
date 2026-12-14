function first_even(nums) {
    for (var i = 0; i < array_length(nums); i++) {
        if (nums[i] mod 2 == 0) {
            return nums[i];
        }
    }
    return -1;
}
