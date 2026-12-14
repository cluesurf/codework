begin
  procedure classifySign(n);
    value n; integer n;
  begin
    if n > 0 then
      outstring(1, "positive")
    else if n < 0 then
      outstring(1, "negative")
    else
      outstring(1, "zero")
  end;

  classifySign(7)
end
