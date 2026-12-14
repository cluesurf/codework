namespace NullableTypesDemo;

method FindNick(id: Integer): nullable String;
begin
  exit if id = 1 then 'ada' else nil;
end;

method NickLength(id: Integer): Integer;
begin
  var nick := FindNick(id);
  if assigned(nick) then
    exit nick.Length;
  exit 0;
end;

end.
