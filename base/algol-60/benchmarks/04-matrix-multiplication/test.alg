comment Harness reading N, A, and B from channel 0 and printing matrix summary;
integer n, i, j, mid;
real trace val, sum val;
ininteger(0, n);
begin
  real array a[1:n, 1:n], b[1:n, 1:n], c[1:n, 1:n];
  for i := 1 step 1 until n do
    for j := 1 step 1 until n do
      inreal(0, a[i, j]);
  for i := 1 step 1 until n do
    for j := 1 step 1 until n do
      inreal(0, b[i, j]);

  multiply matrices(n, a, b, c, trace val, sum val);
  mid := (n % 2) + 1;

  outstring(1, "size ");
  outinteger(1, n);
  outstring(1, "\ntrace ");
  print fixed 6(trace val);
  outstring(1, "\nsum ");
  print fixed 6(sum val);
  outstring(1, "\ncorners ");
  print fixed 6(c[1, 1]);
  outstring(1, " ");
  print fixed 6(c[mid, mid]);
  outstring(1, " ");
  print fixed 6(c[n, n]);
  outstring(1, "\n")
end
