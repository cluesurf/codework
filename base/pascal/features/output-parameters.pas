{$mode objfpc}{$H+}
program OutputParameters;

uses
  SysUtils;

function TryParsePort(const Text: string; out Port: Integer): Boolean;
var
  Parsed: Integer;
begin
  if TryStrToInt(Text, Parsed) and (Parsed > 0) and (Parsed <= 65535) then
  begin
    Port := Parsed;
    Result := True;
  end
  else
  begin
    Port := 0;
    Result := False;
  end;
end;

var
  Port: Integer;
begin
  WriteLn(TryParsePort('8080', Port), ' ', Port);
  WriteLn(TryParsePort('abc', Port), ' ', Port);
end.
