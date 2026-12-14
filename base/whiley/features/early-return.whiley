function firstEven(int[] nums) -> (int):
    int i = 0
    while i < |nums| where i >= 0:
        if nums[i] % 2 == 0:
            return nums[i]
        i = i + 1
    return -1

public export method test():
    assume firstEven([3, 7, 4, 8]) == 4
    assume firstEven([1, 3, 5]) == -1
