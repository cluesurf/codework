program PosttestLoops;

function CountDigits(n: Integer): Integer;
var
  digits: Integer;
begin
  digits := 0;
  repeat
    n := n div 10;
    Inc(digits);
  until n = 0;
  CountDigits := digits;
end;

begin
  WriteLn(CountDigits(0), ' ', CountDigits(4096)); { 1 4 }
end.
