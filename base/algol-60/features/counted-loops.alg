begin
  integer i, sum;
  sum := 0;
  for i := 1 step 1 until 5 do
    sum := sum + i * i;
  outinteger(1, sum)
end
