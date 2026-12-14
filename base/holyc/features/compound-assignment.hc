I64 call_counter = 0;

I64 GetIndex()
{
  call_counter++;
  return 1;
}

U0 BumpSlot(I64 *counts, I64 (*get_index)())
{
  counts[get_index()] += 5;
}

I64 counts[3] = {10, 20, 30};
BumpSlot(counts, &GetIndex);
"slot=%d calls=%d\n", counts[1], call_counter;
