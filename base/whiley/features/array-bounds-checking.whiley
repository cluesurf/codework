function readAt(int[] nums, int index) -> (int)
requires 0 <= index && index < |nums|:
    return nums[index]

public export method test():
    int[] nums = [10, 20, 30]
    assume readAt(nums, 2) == 30
    // readAt(nums, 5) is rejected statically by the verifier
