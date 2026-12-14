program ContinueStatement;

{$APPTYPE CONSOLE}

function SumPositive(const Items: array of Integer): Integer;
var
  Item: Integer;
begin
  Result := 0;
  for Item in Items do
  begin
    if Item < 0 then
      Continue;
    Inc(Result, Item);
  end;
end;

begin
  WriteLn(SumPositive([3, -1, 4, -2, 5]));
  WriteLn(SumPositive([-5, -1]));
end.
