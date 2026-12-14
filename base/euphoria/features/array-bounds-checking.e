function read_at(sequence nums, integer idx)
    return nums[idx]
end function

sequence nums = {10, 20, 30}
printf(1, "Valid=%d\n", {read_at(nums, 3)})
-- read_at(nums, 6) halts with a subscript-out-of-bounds error
