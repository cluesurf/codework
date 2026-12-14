namespace FirstClassDemo;

method AddOne(x: Integer): Integer;
begin
  exit x + 1;
end;

method Square(x: Integer): Integer;
begin
  exit x * x;
end;

method ApplyPipeline: Integer;
begin
  var ops: array of block(x: Integer): Integer := [AddOne, Square];
  var current := 3;
  for each fn in ops do
    current := fn(current);
  exit current;
end;

end.
