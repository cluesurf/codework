# RealField takes binary precision in bits; 170 bits exceeds 50 decimal digits.
R50 = RealField(170)
quotient_field = R50(1) / R50(7)

# Numerical approximation `n` accepts decimal digits directly on exact inputs.
quotient = n(1/7, digits=50)
root_two = n(sqrt(2), digits=30)

assert str(quotient).startswith("0.14285714285714285714285714285714285714285714285714")
assert str(root_two).startswith("1.41421356237309504880168872421")
assert abs(quotient_field - quotient) < R50(10)^(-49)
print(quotient)
print(root_two)
