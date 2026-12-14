module MemorySafety

// Immutable value semantics prevent aliasing and dangling references
int sumSlice(list[int] part) {
    int total = 0;
    for (int n <- part) {
        total += n;
    }
    return total;
}

tuple[int, list[int]] demoSafe() {
    list[int] nums = [1, 2, 3];
    int s = sumSlice(nums[0..3]);
    nums = nums + [4];
    return <s, nums>;
}
