namespace TypeInferenceDemo;

method SumDoubled: Integer;
begin
  var numbers := [1, 2, 3];
  var total := 0;
  for each n in numbers do
    total := total + n * 2;
  exit total;
end;

end.
