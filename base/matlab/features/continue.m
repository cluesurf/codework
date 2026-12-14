% continue skips the remainder of the current loop body
assert(sum_positive([3, -1, 4, -2, 5]) == 12);
assert(sum_positive([-5, -1]) == 0);

function total = sum_positive(items)
    total = 0;
    for value = items
        if value < 0
            continue;
        end
        total = total + value;
    end
end
