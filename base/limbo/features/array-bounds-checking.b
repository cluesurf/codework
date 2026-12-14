readAt(nums: array of int, index: int): int {
    {
        return nums[index];
    } exception {
    "array bounds error" =>
        return -1;
    }
}

check(): (int, int) {
    nums := array[] of {10, 20, 30};
    return (readAt(nums, 2), readAt(nums, 5)); # (30, -1)
}
