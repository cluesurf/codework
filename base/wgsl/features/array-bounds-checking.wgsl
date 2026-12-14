fn readAt(nums: array<i32, 3>, index: u32) -> i32 {
    if (index >= 3u) {
        return -1;
    }
    return nums[index];
}

fn testBounds() -> vec2<i32> {
    let nums = array<i32, 3>(10, 20, 30);
    return vec2<i32>(readAt(nums, 2u), readAt(nums, 5u));
}
