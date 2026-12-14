program FunctionScope;

{$APPTYPE CONSOLE}

function PickLabel(Flag: Boolean): string;
var
  ItemLabel: string;
begin
  if Flag then
  begin
    ItemLabel := 'ready';
  end;
  Result := ItemLabel;
end;

begin
  WriteLn(PickLabel(True));
  WriteLn('empty=', PickLabel(False) = '');
end.
