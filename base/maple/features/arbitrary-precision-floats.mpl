# Digits sets software floating-point precision to any requested decimal digit count.
Digits := 50:
quotient := evalf(1 / 7):
root_two := evalf[30](sqrt(2)):

print(quotient); # 0.14285714285714285714285714285714285714285714285714
print(root_two); # 1.41421356237309504880168872421
