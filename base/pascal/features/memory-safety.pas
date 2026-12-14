{$mode objfpc}{$H+}
program MemorySafety;

type
  TIntArray = array of Integer;

function SumSlice(const Values: array of Integer): Integer;
var
  Index: Integer;
begin
  Result := 0;
  for Index := Low(Values) to High(Values) do
    Inc(Result, Values[Index]);
end;

var
  Numbers: TIntArray;
begin
  Numbers := [2, 4, 6];
  WriteLn(SumSlice(Numbers));
  SetLength(Numbers, Length(Numbers) + 1);
  Numbers[High(Numbers)] := 8;
  WriteLn(Length(Numbers));
end.
