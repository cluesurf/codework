comment Bounds-checked vector read slice followed by safe in-place update;
function sum_slice vec len;
  vars i acc;
  0 -> acc;
  for i from 1 to len do
    acc + subscrv(i, vec) -> acc
  close;
  acc
end;

vars nums total;
{10 20 30 40} -> nums;
sum_slice(nums, 3) -> total;
99 -> subscrv(1, nums);
total =>
nums =>
