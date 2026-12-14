program EscapedIdentifiers;

{$APPTYPE CONSOLE}

function ReadEscaped: string;
var
  &type: string;
begin
  &type := 'widget';
  Result := &type;
end;

begin
  WriteLn(ReadEscaped);
end.
