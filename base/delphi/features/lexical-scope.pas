program LexicalScope;

{$APPTYPE CONSOLE}

const
  Base = 10;

function AddBase(X: Integer): Integer;
begin
  Result := X + Base;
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
