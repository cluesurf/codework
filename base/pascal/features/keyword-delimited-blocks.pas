{$mode objfpc}{$H+}
program KeywordDelimitedBlocks;

function ClassifySign(Value: Integer): string;
begin
  if Value > 0 then
  begin
    Result := 'positive';
  end
  else if Value < 0 then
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
