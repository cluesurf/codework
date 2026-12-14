// Ring lists are 1-indexed (valid indices for 3 elements are 1..3)
func readAt(nums, index)
    return nums[index]

nums = [10, 20, 30]
see readAt(nums, 2) + nl
see readAt(nums, 3) + nl
try
    see readAt(nums, 5) + nl
catch
    see cCatchError + nl
done
