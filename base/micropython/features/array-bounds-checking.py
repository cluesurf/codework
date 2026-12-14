def read_at(nums, index):
    return nums[index]


values = [10, 20, 30]
print(read_at(values, 2))
try:
    read_at(values, 5)
except IndexError as error:
    print("bounds error:", error)
