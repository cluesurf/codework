program BlockScope;
var
  total, innerTotal: Integer;

procedure InnerBlock;
var
  total: Integer;
begin
  total := 25;
  innerTotal := total;
end;

begin
  total := 10;
  InnerBlock;
  WriteLn(innerTotal, ' ', total); { 25 10 }
end.
