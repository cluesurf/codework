# Parallel assignment evaluates both right-hand values before updating either binding.
Swap := proc(left, right)
    local a, b;
    a := left;
    b := right;
    a, b := b, a;
    return [a, b];
end proc:

print(Swap(1, 2)); # [2, 1]
