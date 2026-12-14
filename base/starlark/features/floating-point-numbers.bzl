def circle_area(radius):
    return 3.141592653589793 * radius * radius

# Starlark traps 1.0 / 0.0 as division by zero; float() builds IEEE-754 Infinity and NaN.
POS_INF = float("inf")
NOT_A_NUM = float("nan")

print(circle_area(2.5), POS_INF, NOT_A_NUM != NOT_A_NUM)  # 19.634954084936208 inf True
