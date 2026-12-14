FirstEven := function(nums)
    local n;
    for n in nums do
        if n mod 2 = 0 then
            return n;
        fi;
    od;
    return -1;
end;

Print(FirstEven([3, 7, 8, 10]), " ", FirstEven([1, 3, 5]), "\n");
