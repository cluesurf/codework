begin
  integer base;
  integer procedure addBase(x);
    value x; integer x;
    addBase := x + base;

  integer procedure caller;
  begin
    integer base;
    base := 100;
    caller := addBase(5)
  end;

  base := 10;
  outinteger(1, caller)
end
