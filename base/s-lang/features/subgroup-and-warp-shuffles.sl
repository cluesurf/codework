% 4-lane subgroup shuffle-down butterfly reduction without shared memory
define shuffle_down(lanes, delta)
{
   variable n = length(lanes);
   variable shifted = Int_Type[n];
   variable i;
   for (i = 0; i < n; i++)
   {
      shifted[i] = (i + delta < n) ? lanes[i + delta] : 0;
   }
   return shifted;
}

define sum_subgroup4(lanes)
{
   variable acc = lanes[[:]];
   acc += shuffle_down(acc, 2);
   acc += shuffle_down(acc, 1);
   return acc[0];
}

vmessage("lane 0 sum = %d", sum_subgroup4([1, 2, 3, 4]));
