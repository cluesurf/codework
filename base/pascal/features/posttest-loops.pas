{$mode objfpc}{$H+}
program PosttestLoops;

function CountDigits(Number: Integer): Integer;
var
  Value: Integer;
begin
  Value := Abs(Number);
  Result := 0;
  repeat
    Inc(Result);
    Value := Value div 10;
  until Value = 0;
end;

begin
  WriteLn(CountDigits(0));
  WriteLn(CountDigits(4096));
end.
