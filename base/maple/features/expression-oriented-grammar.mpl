# Maple's `if` operator evaluates directly to a value without a temporary variable.
Parity := proc(n::integer)
    local label;
    label := `if`(n mod 2 = 0, "even", "odd");
    return label;
end proc:

print(Parity(4)); # "even"
print(Parity(7)); # "odd"
