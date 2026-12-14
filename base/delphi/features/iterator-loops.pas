program IteratorLoops;

{$APPTYPE CONSOLE}

function TotalChars(const Words: array of string): Integer;
var
  Word: string;
begin
  Result := 0;
  for Word in Words do
    Inc(Result, Length(Word));
end;

begin
  WriteLn(TotalChars(['ant', 'bear', 'cat']));
  WriteLn(TotalChars([]));
end.
