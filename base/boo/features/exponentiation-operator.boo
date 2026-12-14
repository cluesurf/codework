# Built-in ** operator is right-associative and binds tighter than unary minus.
powerChain = 2 ** 3 ** 2
threeToFour = 3 ** 4
negatedPower = -2 ** 2
squaredNegative = (-2) ** 2

print("2 ** 3 ** 2 = $(powerChain)")     # 512
print("3 ** 4 = $(threeToFour)")         # 81
print("-2 ** 2 = $(negatedPower)")       # -4
print("(-2) ** 2 = $(squaredNegative)")  # 4
