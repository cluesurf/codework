begin
  integer array temps[-2:2];
  temps[-2] := -10;
  temps[-1] := -5;
  temps[0] := 0;
  temps[1] := 5;
  temps[2] := 10;
  outinteger(1, temps[-2] + temps[2])
end
