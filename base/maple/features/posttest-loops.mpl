# A do-until loop evaluates the termination predicate after executing the body once.
CountDigits := proc(value::nonnegint)
    local current, digits;
    current := value;
    digits := 0;
    do
        digits := digits + 1;
        current := iquo(current, 10);
    until current = 0;
    return digits;
end proc:

print(CountDigits(0));    # 1
print(CountDigits(4096)); # 4
