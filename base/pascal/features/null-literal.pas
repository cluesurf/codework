{$mode objfpc}{$H+}
program NullLiteral;

function DisplayName(Nickname: PChar): string;
begin
  if Nickname = nil then
    Result := 'guest'
  else
    Result := string(Nickname);
end;

var
  Nickname: PChar;
begin
  Nickname := nil;
  WriteLn(DisplayName(Nickname));
  Nickname := 'Ada';
  WriteLn(DisplayName(Nickname));
end.
