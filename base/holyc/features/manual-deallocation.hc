I64 SumHeapArray()
{
  I64 *nums = MAlloc(4 * sizeof(I64));
  I64 i, total = 0;
  nums[0] = 5; nums[1] = 10; nums[2] = 15; nums[3] = 20;
  for (i = 0; i < 4; i++)
    total += nums[i];
  Free(nums);
  nums = NULL;
  return total;
}

"%d\n", SumHeapArray;
