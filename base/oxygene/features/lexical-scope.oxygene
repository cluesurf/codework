namespace LexicalScopeDemo;

const
  base = 10;

method AddBase(x: Integer): Integer;
begin
  exit x + base;
end;

method Caller: Integer;
begin
  var base := 100;
  exit AddBase(5); // resolves outer base = 10, returns 15
end;

end.
