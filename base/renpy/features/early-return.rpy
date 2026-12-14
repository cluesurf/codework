init python:
    def first_even(nums):
        for value in nums:
            if value % 2 == 0:
                return value
        return -1

label start:
    $ found = first_even([3, 7, 8, 10])
    "First even: [found]"
    return
