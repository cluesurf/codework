{$mode objfpc}{$H+}{$modeswitch nestedcomments}
program NestedBlockComments;

function ActiveValue: Integer;
begin
  { Disabled alternative implementation:
    { Result := 10 + 20; }
    Result := 99; }
  Result := 42;
end;

begin
  WriteLn(ActiveValue);
end.
