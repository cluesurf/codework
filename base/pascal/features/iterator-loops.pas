{$mode objfpc}{$H+}
program IteratorLoops;

function TotalChars(const Words: array of string): Integer;
var
  Item: string;
begin
  Result := 0;
  for Item in Words do
    Inc(Result, Length(Item));
end;

begin
  WriteLn(TotalChars(['ant', 'bear', 'cat']));
  WriteLn(TotalChars([]));
end.
