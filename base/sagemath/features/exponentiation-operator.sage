# SageMath preparses caret `^` to right-associative exponentiation (`**`),
# binding tighter than unary negation.
tower = 2^3^2
negated = -2^2
fourth = 3^4

assert tower == 512
assert negated == -4
assert fourth == 81
print(tower, negated, fourth)
