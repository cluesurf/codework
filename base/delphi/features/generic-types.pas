program GenericTypes;

{$APPTYPE CONSOLE}

type
  TSequence = record
    class function FirstOrDefault<T>(const Items: TArray<T>; const Fallback: T): T; static;
  end;

class function TSequence.FirstOrDefault<T>(const Items: TArray<T>; const Fallback: T): T;
begin
  if Length(Items) > 0 then
    Result := Items[0]
  else
    Result := Fallback;
end;

begin
  WriteLn(TSequence.FirstOrDefault<Integer>([10, 20], 0));
  WriteLn(TSequence.FirstOrDefault<string>([], 'none'));
end.
