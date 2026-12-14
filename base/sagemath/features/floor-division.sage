# Floor division `//` rounds quotients toward negative infinity, unlike trunc().
positive_floor = 7 // 2
negative_floor = -7 // 2
both_negative = -7 // -2
truncated = trunc(-7/2)

assert positive_floor == 3
assert negative_floor == -4
assert both_negative == 3
assert truncated == -3
print(positive_floor, negative_floor, both_negative, truncated)
