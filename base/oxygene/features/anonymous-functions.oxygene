namespace ClosuresDemo;

method MakeAdder(step: Integer): block(x: Integer): Integer;
begin
  exit x -> x + step;
end;

method Run: Integer;
begin
  var addFive := MakeAdder(5);
  exit addFive(7);
end;

end.
