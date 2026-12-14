program BlockScope;

{$APPTYPE CONSOLE}

var
  Total: Integer = 10;

procedure BlockScopeDemo(out InnerTotal, OuterTotal: Integer);
begin
  begin
    var Total := 25;
    InnerTotal := Total;
  end;
  OuterTotal := Total;
end;

var
  InnerValue, OuterValue: Integer;
begin
  BlockScopeDemo(InnerValue, OuterValue);
  WriteLn('(', InnerValue, ', ', OuterValue, ')');
end.
