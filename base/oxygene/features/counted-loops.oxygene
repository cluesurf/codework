namespace CountedLoopDemo;

method SumOfSquares: Integer;
begin
  var sum := 0;
  for i: Integer := 1 to 5 do
    sum := sum + i * i;
  exit sum;
end;

end.
