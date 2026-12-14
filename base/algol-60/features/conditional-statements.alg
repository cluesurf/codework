begin
  procedure recordSign(n);
    value n; integer n;
  begin
    if n > 0 then
      outstring(1, "pos")
    else if n = 0 then
      outstring(1, "zero")
    else
      outstring(1, "neg")
  end;

  recordSign(-5)
end
