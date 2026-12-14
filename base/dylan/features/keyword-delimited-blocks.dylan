define function classify-sign (n :: <integer>) => (label :: <string>)
  if (n > 0)
    "positive"
  elseif (n < 0)
    "negative"
  else
    "zero"
  end if
end function;

classify-sign(5);   // "positive"
classify-sign(-2);  // "negative"
classify-sign(0);   // "zero"
