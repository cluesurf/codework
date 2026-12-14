program TypeAliases;

{$APPTYPE CONSOLE}

uses
  System.Generics.Collections;

type
  TPoint2D = TPair<Double, Double>;

function Manhattan(const Point: TPoint2D): Double;
begin
  Result := Abs(Point.Key) + Abs(Point.Value);
end;

var
  Pair: TPair<Double, Double>;
begin
  Pair := TPair<Double, Double>.Create(3.0, 4.0);
  WriteLn(Manhattan(Pair):0:1);
end.
