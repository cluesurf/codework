comment Sieve of Eratosthenes with split base-10^9 sum limbs for exact 64-bit totals;
procedure sieve primes(limit, prime count, last prime, sum high, sum low);
value limit;
integer limit, prime count, last prime, sum high, sum low;
begin
  integer base, p, m, n;
  base := 1000000000;
  prime count := 0;
  last prime := 0;
  sum high := 0;
  sum low := 0;

  if limit >= 2 then
  begin
    Boolean array is prime[0:limit];
    is prime[0] := false;
    is prime[1] := false;
    for n := 2 step 1 until limit do
      is prime[n] := true;

    p := 2;
    for p := p while p * p <= limit do
    begin
      if is prime[p] then
      begin
        m := p * p;
        for m := m while m <= limit do
        begin
          is prime[m] := false;
          m := m + p
        end
      end;
      p := p + 1
    end;

    for n := 2 step 1 until limit do
    begin
      if is prime[n] then
      begin
        prime count := prime count + 1;
        last prime := n;
        sum low := sum low + n;
        if sum low >= base then
        begin
          sum low := sum low - base;
          sum high := sum high + 1
        end
      end
    end
  end
end;

procedure print unsigned integer(value);
value value;
integer value;
begin
  integer array digits[1:20];
  integer len, q, r, i;
  if value = 0 then
    outstring(1, "0")
  else
  begin
    len := 0;
    q := value;
    for q := q while q > 0 do
    begin
      r := q - (q % 10) * 10;
      len := len + 1;
      digits[len] := r;
      q := q % 10
    end;
    for i := len step -1 until 1 do
      outchar(1, "0123456789", digits[i] + 1)
  end
end;

procedure print split sum(sum high, sum low);
value sum high, sum low;
integer sum high, sum low;
begin
  integer divisor, digit, rem;
  if sum high = 0 then
    print unsigned integer(sum low)
  else
  begin
    print unsigned integer(sum high);
    divisor := 100000000;
    rem := sum low;
    for divisor := divisor while divisor >= 1 do
    begin
      digit := rem % divisor;
      outchar(1, "0123456789", digit + 1);
      rem := rem - digit * divisor;
      divisor := divisor % 10
    end
  end
end;
