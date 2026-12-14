# Enabling assertlevel activates runtime ASSERT checks inside procedures.
kernelopts(assertlevel = 2):

PositiveRatio := proc(numerator::numeric, denominator::numeric)
    ASSERT(denominator > 0, "denominator must be positive");
    return numerator / denominator;
end proc:

print(PositiveRatio(10, 2)); # 5
try
    PositiveRatio(10, 0);
catch "assertion failed":
    print("assertion failure caught");
end try:
