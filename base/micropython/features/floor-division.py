positive_floor = 7 // 2
negative_floor = -7 // 2
both_negative = -7 // -2
truncated = int(-7 / 2)

assert (positive_floor, negative_floor, both_negative, truncated) == (3, -4, 3, -3)
print(positive_floor, negative_floor, both_negative, truncated)
