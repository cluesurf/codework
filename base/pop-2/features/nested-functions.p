comment Local helper function square nested inside hypotenuse;
function hypotenuse width height;
  function square value;
    value * value
  end;
  sqrt(square(width) + square(height))
end;

hypotenuse(3, 4) =>
