positive_floor = 7 // 2
negative_floor = -7 // 2
both_negative_floor = -7 // -2
truncated_toward_zero = int(-7 / 2)

assert positive_floor == 3
assert negative_floor == -4
assert both_negative_floor == 3
assert truncated_toward_zero == -3
print(positive_floor, negative_floor, both_negative_floor, truncated_toward_zero)
