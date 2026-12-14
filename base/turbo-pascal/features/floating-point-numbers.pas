{$N+}
program FloatingPointNumbers;

function CircleArea(radius: Double): Double;
begin
  CircleArea := 3.141592653589793 * radius * radius;
end;

var
  zero, posInf, nanVal: Double;
begin
  WriteLn(CircleArea(2.5):0:15);
  zero := 0.0;
  posInf := 1.0 / zero;
  nanVal := zero / zero;
  WriteLn(posInf > 0.0, ' ', nanVal <> nanVal);
end.
