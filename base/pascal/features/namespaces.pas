// Pascal units also provide dotted namespaces (e.g. unit Data.Csv -> Data.Csv.Format).
{$mode objfpc}{$H+}
{$modeswitch advancedrecords}
program NamespacesDemo;

type
  Csv = record
    class function Format(const Items: array of string): string; static;
  end;

  Tsv = record
    class function Format(const Items: array of string): string; static;
  end;

class function Csv.Format(const Items: array of string): string;
var
  Index: Integer;
begin
  Result := '';
  for Index := Low(Items) to High(Items) do
  begin
    if Index > Low(Items) then
      Result := Result + ',';
    Result := Result + Items[Index];
  end;
end;

class function Tsv.Format(const Items: array of string): string;
var
  Index: Integer;
begin
  Result := '';
  for Index := Low(Items) to High(Items) do
  begin
    if Index > Low(Items) then
      Result := Result + #9;
    Result := Result + Items[Index];
  end;
end;

begin
  WriteLn(Csv.Format(['a', 'b']));
  WriteLn(Tsv.Format(['a', 'b']));
end.
