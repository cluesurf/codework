{$mode objfpc}{$H+}
program TypeAliases;

type
  TFloatPair = array[0..1] of Double;
  TPoint2D = TFloatPair;

function Manhattan(const Point: TPoint2D): Double;
begin
  Result := Abs(Point[0]) + Abs(Point[1]);
end;

var
  Coordinates: TFloatPair = (3.0, 4.0);
begin
  WriteLn(Manhattan(Coordinates):0:1);
end.
