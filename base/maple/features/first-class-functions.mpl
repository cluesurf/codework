# Procedures are ordinary values that can be stored in lists and invoked dynamically.
AddOne := x -> x + 1:
Square := x -> x * x:

ApplyAll := proc(operations::list(procedure), start::numeric)
    local value, fn;
    value := start;
    for fn in operations do
        value := fn(value);
    end do;
    return value;
end proc:

print(ApplyAll([AddOne, Square], 3)); # 16
