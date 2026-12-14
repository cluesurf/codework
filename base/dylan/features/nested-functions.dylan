define function hypotenuse (width :: <double-float>, height :: <double-float>)
 => (length :: <double-float>)
  local method square (value :: <double-float>) => (sq :: <double-float>)
          value * value
        end method;
  sqrt(square(width) + square(height))
end function;

hypotenuse(3.0d0, 4.0d0); // 5.0d0
