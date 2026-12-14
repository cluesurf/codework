# The next keyword skips the rest of the current loop iteration immediately.
SumPositive := proc(items::list(numeric))
    local total, item;
    total := 0;
    for item in items do
        if item < 0 then
            next;
        end if;
        total := total + item;
    end do;
    return total;
end proc:

print(SumPositive([3, -1, 4, -2, 5])); # 12
print(SumPositive([-5, -1]));          # 0
