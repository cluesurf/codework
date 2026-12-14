begin
  integer procedure halvings(n);
    value n; integer n;
  begin
    integer steps;
    steps := 0;
    for n := n while n > 1 do
    begin
      n := n ÷ 2;
      steps := steps + 1
    end;
    halvings := steps
  end;

  outinteger(1, halvings(1));
  outinteger(1, halvings(16))
end
