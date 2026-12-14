program ContinueDemo;
const
  Items: array[0..4] of Integer = (3, -1, 4, -2, 5);
var
  i, total: Integer;
begin
  total := 0;
  for i := 0 to 4 do
  begin
    if Items[i] < 0 then
      Continue;
    total := total + Items[i];
  end;
  WriteLn(total); { 12 }
end.
