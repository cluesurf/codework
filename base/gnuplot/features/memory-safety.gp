# Arrays are bounds-checked and released deterministically via undefine
array nums[3] = [10, 20, 30]
sum = 0
do for [i = 1:|nums|] {
    sum = sum + nums[i]
}
nums[1] = 15
print sprintf("sum=%d first=%d", sum, nums[1])
undefine nums
