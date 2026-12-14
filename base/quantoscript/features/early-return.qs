func first_even(nums) {
    index = 1
    while index <= len(nums) {
        if nums[index] % 2 == 0 {
            return nums[index]
        }
        index = index + 1
    }
    return -1
}

print(first_even([3, 7, 8, 10]))
print(first_even([1, 3, 5]))
