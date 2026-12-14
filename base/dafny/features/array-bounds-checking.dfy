method ReadAt(nums: array<int>, index: int) returns (value: int)
{
  expect 0 <= index < nums.Length, "index out of bounds";
  value := nums[index];
}

method Main() {
  var nums := new int[3] [10, 20, 30];
  var valid := ReadAt(nums, 2);
  assert valid == 30;
  // Calling ReadAt(nums, 5) halts deterministically at the bounds check.
  print valid, "\n";
}
