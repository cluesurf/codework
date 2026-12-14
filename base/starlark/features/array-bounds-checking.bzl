def read_at(nums, index):
    return nums[index]

NUMS = [10, 20, 30]
print(read_at(NUMS, 2))  # 30
# Calling read_at(NUMS, 5) aborts with an index-out-of-range error.
