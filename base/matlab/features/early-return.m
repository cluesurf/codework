% return exits the enclosing function immediately on the first match
assert(first_even([1, 3, 8, 10]) == 8);
assert(first_even([1, 3, 5]) == -1);

function found = first_even(nums)
    for value = nums
        if mod(value, 2) == 0
            found = value;
            return;
        end
    end
    found = -1;
end
