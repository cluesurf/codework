{$mode objfpc}{$H+}
program GenericTypes;

generic function FirstOrDefault<T>(const Items: array of T; const Fallback: T): T;
begin
  if Length(Items) > 0 then
    Result := Items[0]
  else
    Result := Fallback;
end;

begin
  WriteLn(specialize FirstOrDefault<Integer>([10, 20], 0));
  WriteLn(specialize FirstOrDefault<string>([], 'none'));
end.
