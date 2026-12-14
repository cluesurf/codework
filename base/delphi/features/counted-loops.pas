program CountedLoops;

{$APPTYPE CONSOLE}

function SumSquares(First, Last: Integer): Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := First to Last do
    Inc(Result, I * I);
end;

begin
  WriteLn(SumSquares(1, 5));
  WriteLn(SumSquares(1, 3));
end.
