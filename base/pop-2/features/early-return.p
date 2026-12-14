comment Return immediately from first_even upon finding the first even number;
function first_even nums;
  vars x;
  while not(null(nums)) do
    hd(nums) -> x;
    if rem(x, 2) = 0 then
      x; exitfrom(first_even)
    close;
    tl(nums) -> nums
  close;
  -1
end;

first_even([3 7 8 10]) =>
