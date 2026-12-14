# Inline `if` expressions yield a value directly without pre-declaring a mutable binding.
Classify := proc(temp::numeric)
    local tier;
    tier := `if`(temp >= 30, "hot", `if`(temp >= 15, "mild", "cold"));
    return tier;
end proc:

print(Classify(32)); # "hot"
print(Classify(20)); # "mild"
print(Classify(5));  # "cold"
