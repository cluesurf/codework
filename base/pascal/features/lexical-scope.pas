{$mode objfpc}{$H+}
program LexicalScope;

const
  Base = 10;

function AddBase(Value: Integer): Integer;
begin
  Result := Value + Base;
end;

function RunCaller: Integer;
var
  Base: Integer;
begin
  Base := 100;
  Result := AddBase(5);
end;

begin
  WriteLn(RunCaller);
end.
