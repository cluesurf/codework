program VariadicParameters;

{$APPTYPE CONSOLE}

function SumAll(const Values: array of Integer): Integer;
var
  Value: Integer;
begin
  Result := 0;
  for Value in Values do
    Inc(Result, Value);
end;

begin
  WriteLn(SumAll([1, 2, 3, 4]));
  WriteLn(SumAll([]));
end.
