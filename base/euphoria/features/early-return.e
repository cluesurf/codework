function first_even(sequence nums)
    for i = 1 to length(nums) do
        if remainder(nums[i], 2) = 0 then
            return nums[i]
        end if
    end for
    return -1
end function

printf(1, "%d %d\n", {
    first_even({3, 7, 8, 10}),
    first_even({1, 3, 5})
})
