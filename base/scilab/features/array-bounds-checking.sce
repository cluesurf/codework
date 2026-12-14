function val = readAt(nums, index)
    // Scilab arrays are 1-based and check bounds at runtime
    val = nums(index + 1);
endfunction

nums = [10, 20, 30];
ok = readAt(nums, 2); // 30
try
    bad = readAt(nums, 5);
catch
    bad = -1; // "Invalid index" error trapped
end
disp([ok, bad]);
