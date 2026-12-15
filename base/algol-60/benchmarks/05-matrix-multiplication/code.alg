comment Dense row-major i-k-j matrix multiplication in ALGOL 60;
procedure multiply matrices(n, a, b, c, trace val, sum val);
value n;
integer n;
real array a, b, c;
real trace val, sum val;
begin
  integer i, j, k;
  real aik;
  for i := 1 step 1 until n do
    for j := 1 step 1 until n do
      c[i, j] := 0.0;

  for i := 1 step 1 until n do
    for k := 1 step 1 until n do
    begin
      aik := a[i, k];
      for j := 1 step 1 until n do
        c[i, j] := c[i, j] + aik * b[k, j]
    end;

  trace val := 0.0;
  sum val := 0.0;
  for i := 1 step 1 until n do
  begin
    trace val := trace val + c[i, i];
    for j := 1 step 1 until n do
      sum val := sum val + c[i, j]
  end
end;

procedure print fixed 6(val);
value val;
real val;
begin
  real abs val, scaled, frac part;
  integer int part, frac int, divisor, digit, len, q, r, i;
  integer array digits[1:20];
  if val < 0.0 then
  begin
    outstring(1, "-");
    abs val := -val
  end
  else
    abs val := val;

  scaled := abs val + 0.0000005;
  int part := entier(scaled);
  frac part := scaled - int part;
  frac int := entier(frac part * 1000000.0);

  if int part = 0 then
    outstring(1, "0")
  else
  begin
    len := 0;
    q := int part;
    for q := q while q > 0 do
    begin
      r := q - (q % 10) * 10;
      len := len + 1;
      digits[len] := r;
      q := q % 10
    end;
    for i := len step -1 until 1 do
      outchar(1, "0123456789", digits[i] + 1)
  end;

  outstring(1, ".");
  divisor := 100000;
  for divisor := divisor while divisor >= 1 do
  begin
    digit := frac int % divisor;
    outchar(1, "0123456789", digit + 1);
    frac int := frac int - digit * divisor;
    divisor := divisor % 10
  end
end;
