program KeywordDelimitedBlocks;

{$APPTYPE CONSOLE}

function ClassifySign(N: Integer): string;
begin
  if N > 0 then
  begin
    Result := 'positive';
  end
  else if N < 0 then
  begin
    Result := 'negative';
  end
  else
  begin
    Result := 'zero';
  end;
end;

begin
  WriteLn(ClassifySign(5));
  WriteLn(ClassifySign(-2));
  WriteLn(ClassifySign(0));
end.
