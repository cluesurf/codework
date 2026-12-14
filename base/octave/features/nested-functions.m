function h = hypotenuse(width, height)
  function out = square(value)
    out = value * value;
  endfunction
  h = sqrt(square(width) + square(height));
endfunction

printf("%.1f\n", hypotenuse(3, 4));
