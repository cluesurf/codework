{$mode objfpc}{$H+}
program BlockScope;

procedure BlockScopeDemo(out InnerTotal, OuterTotal: Integer);
var
  Total: Integer;

  procedure InnerBlock;
  var
    Total: Integer;
  begin
    Total := 25;
    InnerTotal := Total;
  end;

begin
  Total := 10;
  InnerBlock;
  OuterTotal := Total;
end;

var
  InnerValue, OuterValue: Integer;
begin
  BlockScopeDemo(InnerValue, OuterValue);
  WriteLn(InnerValue, ', ', OuterValue);
end.
