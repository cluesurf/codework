{$mode objfpc}{$H+}
program LineComments;

// Returns twice the supplied integer value.
function DoubleValue(Number: Integer): Integer;
begin
  Result := 2 * Number; // Multiply input by 2
end;

begin
  WriteLn(DoubleValue(6));
  WriteLn(DoubleValue(-3));
end.
