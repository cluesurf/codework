function val = readAt(nums, index)
  val = nums(index);
endfunction

nums = [10, 20, 30];
printf("valid=%d\n", readAt(nums, 3));
try
  readAt(nums, 5);
catch err
  printf("caught: %s\n", err.message);
end_try_catch
