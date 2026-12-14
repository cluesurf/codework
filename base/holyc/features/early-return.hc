I64 FirstEven(I64 *nums, I64 count)
{
  I64 i;
  for (i = 0; i < count; i++) {
    if (nums[i] % 2 == 0)
      return nums[i];
  }
  return -1;
}

I64 data[5] = {3, 7, 10, 14, 9};
"%d\n", FirstEven(data, 5);
