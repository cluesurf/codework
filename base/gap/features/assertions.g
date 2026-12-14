SetAssertionLevel(1);

PositiveRatio := function(numerator, denominator)
    Assert(1, denominator > 0, "denominator must be positive");
    return numerator / denominator;
end;

Print(PositiveRatio(6, 3), "\n");
