program CountedLoops;
var
  i, total: Integer;
begin
  total := 0;
  for i := 1 to 5 do
    total := total + i * i;
  WriteLn(total); { 55 }
end.
