ReadAt := function(nums, index)
    return nums[index];
end;

nums := [10, 20, 30];
Print(ReadAt(nums, 2), "\n");
res := CALL_WITH_CATCH(ReadAt, [nums, 5]);
Print(res[1], "\n");
