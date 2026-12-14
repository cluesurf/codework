{$mode objfpc}{$H+}
program ContinueDemo;

function SumPositive(const Items: array of Integer): Integer;
var
  Index: Integer;
begin
  Result := 0;
  for Index := Low(Items) to High(Items) do
  begin
    if Items[Index] < 0 then
      Continue;
    Inc(Result, Items[Index]);
  end;
end;

begin
  WriteLn(SumPositive([3, -1, 4, -2, 5]));
  WriteLn(SumPositive([-5, -1]));
end.
