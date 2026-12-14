function found = first_even(nums)
    found = -1;
    for value = nums
        if modulo(value, 2) == 0 then
            found = value;
            return;
        end
    end
endfunction

disp([first_even([3, 7, 8, 10]), first_even([1, 3, 5])]); // 8  -1
