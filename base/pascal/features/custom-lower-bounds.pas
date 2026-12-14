{$mode objfpc}{$H+}
program CustomLowerBounds;

function SumExtremes: Integer;
const
  Temperatures: array[-2..2] of Integer = (-10, -5, 0, 5, 10);
begin
  Result := Temperatures[-2] + Temperatures[2];
end;

begin
  WriteLn(SumExtremes);
end.
