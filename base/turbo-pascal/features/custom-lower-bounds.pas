program CustomLowerBounds;
const
  Temps: array[-2..2] of Integer = (-10, -5, 0, 5, 10);
begin
  WriteLn(Temps[-2] + Temps[2]); { 0 }
end.
