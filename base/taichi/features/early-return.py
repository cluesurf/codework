import taichi as ti

ti.init(arch=ti.cpu)

def first_even(nums: list[int]) -> int:
    for value in nums:
        if value % 2 == 0:
            return value
    return -1

print(first_even([3, 7, 8, 12]), first_even([1, 5, 9]))
