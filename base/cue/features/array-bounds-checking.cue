// Indexing a list enforces bounds and produces bottom (_|_) on out-of-range indices.
nums: [10, 20, 30]

validItem: nums[2] // 30
// nums[5] fails bounds checking with: index out of range [5] with length 3
#OutOfBounds: nums[5]
