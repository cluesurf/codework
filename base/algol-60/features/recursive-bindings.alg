begin
  integer procedure factorial(n);
    value n; integer n;
  begin
    if n <= 1 then
      factorial := 1
    else
      factorial := n * factorial(n - 1)
  end;

  outinteger(1, factorial(5))
end
