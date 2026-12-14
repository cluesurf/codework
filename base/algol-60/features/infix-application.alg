begin
  Boolean procedure divides(a, b);
    value a, b; integer a, b;
    divides := (b - (b ÷ a) * a) = 0;

  if divides(3, 12) then
    outstring(1, "true")
  else
    outstring(1, "false")
end
