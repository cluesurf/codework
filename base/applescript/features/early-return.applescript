on firstEven(nums)
    repeat with n in nums
        if (n mod 2) = 0 then
            return contents of n
        end if
    end repeat
    return -1
end firstEven

return {firstEven({3, 7, 8, 10}), firstEven({1, 3, 5})}
