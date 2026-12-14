begin
  integer procedure readAt(nums, index);
    value index; integer index; integer array nums;
    readAt := nums[index];

  integer array nums[0:2];
  nums[0] := 10; nums[1] := 20; nums[2] := 30;
  outinteger(1, readAt(nums, 2));
  comment readAt(nums, 5) traps at runtime on bounds-checked implementations ;
end
