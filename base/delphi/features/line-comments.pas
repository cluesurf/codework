program LineComments;

{$APPTYPE CONSOLE}

// Doubles an integer by multiplying it by 2.
function DoubleValue(N: Integer): Integer;
begin
  Result := N * 2; // multiply input by 2
end;

begin
  WriteLn(DoubleValue(6));
  WriteLn(DoubleValue(-3));
end.
