method FirstEven(nums: seq<int>) returns (result: int)
{
  for i := 0 to |nums| {
    if nums[i] % 2 == 0 {
      return nums[i];
    }
  }
  return -1;
}

method Main() {
  var found := FirstEven([1, 3, 8, 10]);
  var missing := FirstEven([1, 3, 5]);
  print found, ", ", missing, "\n";
}
