comment Arbitrary-precision integer power and factorial without overflow;
function power base exp;
  if exp = 0 then 1 else base * power(base, exp - 1) close
end;

function fact n;
  if n =< 1 then 1 else n * fact(n - 1) close
end;

power(2, 100) =>
fact(30) =>
