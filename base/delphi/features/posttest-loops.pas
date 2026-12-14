program PosttestLoops;

{$APPTYPE CONSOLE}

function CountDigits(N: Integer): Integer;
begin
  Result := 0;
  repeat
    Inc(Result);
    N := N div 10;
  until N = 0;
end;

begin
  WriteLn(CountDigits(0));
  WriteLn(CountDigits(4096));
end.
