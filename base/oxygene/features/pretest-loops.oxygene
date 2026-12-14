namespace PretestLoopDemo;

method Halvings(n: Integer): Integer;
begin
  var steps := 0;
  while n > 1 do begin
    n := n div 2;
    inc(steps);
  end;
  exit steps;
end;

end.
