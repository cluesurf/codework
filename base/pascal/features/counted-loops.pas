{$mode objfpc}{$H+}
program CountedLoops;

function SumSquares(StartValue, EndValue: Integer): Integer;
var
  Index: Integer;
begin
  Result := 0;
  for Index := StartValue to EndValue do
    Inc(Result, Index * Index);
end;

begin
  WriteLn(SumSquares(1, 5));
  WriteLn(SumSquares(1, 3));
end.
