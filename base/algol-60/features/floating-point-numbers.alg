begin
  real procedure circleArea(radius);
    value radius; real radius;
    circleArea := 3.141592653589793 * radius * radius;

  outreal(1, circleArea(2.5))
end
