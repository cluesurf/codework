namespace HigherOrderDemo;

method ApplyTwice(fn: block(x: Integer): Integer; value: Integer): Integer;
begin
  exit fn(fn(value));
end;

method Run: Integer;
begin
  exit ApplyTwice(x -> x + 3, 4);
end;

end.
