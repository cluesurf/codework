# return exits the enclosing procedure immediately upon finding the first match.
FirstEven := proc(nums::list(integer))
    local n;
    for n in nums do
        if n mod 2 = 0 then
            return n;
        end if;
    end do;
    return -1;
end proc:

print(FirstEven([1, 3, 8, 10])); # 8
print(FirstEven([1, 3, 5]));     # -1
