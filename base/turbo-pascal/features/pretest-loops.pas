program PretestLoops;

function Halvings(n: Integer): Integer;
var
  steps: Integer;
begin
  steps := 0;
  while n > 1 do
  begin
    n := n div 2;
    Inc(steps);
  end;
  Halvings := steps;
end;

begin
  WriteLn(Halvings(1), ' ', Halvings(16)); { 0 4 }
end.
