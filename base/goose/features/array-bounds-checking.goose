fn readAt(nums: i32[:], index: i64) -> i32 {
    return nums[index];
}

fn main() {
    let nums = [10, 20, 30];
    print(readAt(nums, 2)); // 30
    // readAt(nums, 5); // runtime bounds check traps: index out of bounds
}
