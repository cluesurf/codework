begin
  real procedure hypotenuse(width, height);
    value width, height; real width, height;
  begin
    real procedure square(v);
      value v; real v;
      square := v * v;
    hypotenuse := sqrt(square(width) + square(height))
  end;

  outreal(1, hypotenuse(3.0, 4.0))
end
