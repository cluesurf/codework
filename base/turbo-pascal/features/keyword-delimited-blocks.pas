program KeywordBlocks;

function ClassifySign(n: Integer): string;
begin
  if n > 0 then
  begin
    ClassifySign := 'positive';
  end
  else if n < 0 then
  begin
    ClassifySign := 'negative';
  end
  else
  begin
    ClassifySign := 'zero';
  end;
end;

begin
  WriteLn(ClassifySign(7), ' ', ClassifySign(-3), ' ', ClassifySign(0));
end.
