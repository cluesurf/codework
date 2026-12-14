func readAt(_ nums: [Int], _ index: Int) -> Int {
    nums[index]
}

let nums = [10, 20, 30]
print(readAt(nums, 2))
// readAt(nums, 5) traps at runtime with an index-out-of-bounds fatal error.
