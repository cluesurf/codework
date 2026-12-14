program LexicalScope;
var
  base: Integer;

function AddBase(x: Integer): Integer;
begin
  AddBase := x + base;
end;

procedure Caller;
var
  base: Integer;
begin
  base := 100;
  WriteLn(AddBase(5)); { 15 }
end;

begin
  base := 10;
  Caller;
end.
