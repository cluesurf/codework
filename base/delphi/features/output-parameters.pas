program OutputParameters;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

function TryParsePort(const Text: string; out Port: Integer): Boolean;
begin
  Result := TryStrToInt(Text, Port);
  if not Result then
    Port := 0;
end;

var
  Port: Integer;
begin
  WriteLn(TryParsePort('8080', Port), ' ', Port);
  WriteLn(TryParsePort('abc', Port), ' ', Port);
end.
