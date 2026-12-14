{$mode objfpc}{$H+}
program PretestLoops;

function Halvings(Number: Integer): Integer;
var
  Value: Integer;
begin
  Value := Number;
  Result := 0;
  while Value > 1 do
  begin
    Value := Value div 2;
    Inc(Result);
  end;
end;

begin
  WriteLn(Halvings(16));
  WriteLn(Halvings(1));
end.
