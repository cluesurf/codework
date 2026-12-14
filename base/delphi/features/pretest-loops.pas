program PretestLoops;

{$APPTYPE CONSOLE}

function Halvings(N: Integer): Integer;
begin
  Result := 0;
  while N > 1 do
  begin
    N := N div 2;
    Inc(Result);
  end;
end;

begin
  WriteLn(Halvings(16));
  WriteLn(Halvings(1));
end.
