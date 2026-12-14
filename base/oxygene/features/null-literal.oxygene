namespace NullLiteralDemo;

method DisplayName(nickname: nullable String): String;
begin
  if nickname = nil then
    exit 'guest';
  exit nickname;
end;

method Run: String;
begin
  var nickname: nullable String := nil;
  exit DisplayName(nickname);
end;

end.
