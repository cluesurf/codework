// Delphi units also form dotted namespaces (e.g. unit Data.Csv -> Data.Csv.Format).
program NamespacesDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Csv = record
    class function Format(const Items: array of string): string; static;
  end;

  Tsv = record
    class function Format(const Items: array of string): string; static;
  end;

class function Csv.Format(const Items: array of string): string;
begin
  Result := string.Join(',', Items);
end;

class function Tsv.Format(const Items: array of string): string;
begin
  Result := string.Join(#9, Items);
end;

begin
  WriteLn(Csv.Format(['a', 'b']));
  WriteLn(Tsv.Format(['a', 'b']));
end.
