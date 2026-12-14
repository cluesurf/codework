namespace FloatingPointDemo;

method CircleArea(radius: Double): Double;
begin
  exit 3.141592653589793 * radius * radius;
end;

method CheckFloats: tuple of (Double, Boolean, Boolean);
begin
  var area := CircleArea(2.5);
  var inf := 1.0 / 0.0;
  var nan := 0.0 / 0.0;
  exit (area, Double.IsInfinity(inf), nan <> nan);
end;

end.
