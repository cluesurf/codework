// Every vector index is bounds-checked at runtime
def read_at(nums: [int], index: int) -> int:
    return nums[index]

let nums = [10, 20, 30]
assert read_at(nums, 2) == 30
print(read_at(nums, 2))
// read_at(nums, 5)  // traps at runtime with index-out-of-bounds error
