function sumMiddleSlice
  output Integer total;
protected
  constant Integer nums[5] = {10, 20, 30, 40, 50};
algorithm
  // 1-based slice nums[2:4] selects {20, 30, 40} -> 90
  total := sum(nums[2:4]);
end sumMiddleSlice;
