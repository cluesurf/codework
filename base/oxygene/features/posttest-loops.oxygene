namespace PosttestLoopDemo;

method CountDigits(n: Integer): Integer;
begin
  var digits := 0;
  repeat
    n := n div 10;
    inc(digits);
  until n = 0;
  exit digits;
end;

end.
