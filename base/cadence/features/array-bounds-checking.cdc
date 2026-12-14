access(all) fun readAt(_ nums: [Int], _ index: Int): Int {
    // Out-of-bounds indexing such as readAt([10, 20, 30], 5) traps safely at runtime.
    return nums[index]
}

access(all) fun main(): Int {
    let nums = [10, 20, 30]
    return readAt(nums, 2)
}
