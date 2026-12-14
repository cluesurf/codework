program TypeAliases;
type
  TPair = record
    X, Y: Real;
  end;
  TPoint2D = TPair;

function Manhattan(p: TPoint2D): Real;
begin
  Manhattan := Abs(p.X) + Abs(p.Y);
end;

var
  raw: TPair;
begin
  raw.X := 3.0;
  raw.Y := 4.0;
  WriteLn(Manhattan(raw):0:1); { 7.0 }
end.
