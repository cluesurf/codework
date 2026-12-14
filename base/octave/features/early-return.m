function found = first_even(nums)
  for val = nums
    if (mod(val, 2) == 0)
      found = val;
      return;
    endif
  endfor
  found = -1;
endfunction

printf("%d %d\n", first_even([3, 7, 4, 8]), first_even([1, 3, 5]));
