program TypeInference;

{$APPTYPE CONSOLE}

function DoubledSum: Integer;
begin
  var Items := TArray<Integer>.Create(1, 2, 3);
  var Total := 0;
  for var Value in Items do
    Total := Total + Value * 2;
  Result := Total;
end;

begin
  WriteLn(DoubledSum);
end.
