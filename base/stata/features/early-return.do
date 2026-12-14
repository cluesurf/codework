mata:
real scalar first_even(real rowvector nums)
{
    real scalar i
    for (i = 1; i <= cols(nums); i++) {
        if (mod(nums[i], 2) == 0) return(nums[i])
    }
    return(-1)
}

first_even((3, 7, 4, 8))
first_even((1, 5, 9))
end
