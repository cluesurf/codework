namespace ContinueDemo;

method SumPositives: Integer;
begin
  var items := [3, -1, 4, -2, 5];
  var total := 0;
  for each item in items do begin
    if item < 0 then
      continue;
    total := total + item;
  end;
  exit total;
end;

end.
