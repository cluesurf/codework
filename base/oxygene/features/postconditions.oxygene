namespace PostconditionsDemo;

method AbsVal(x: Integer): Integer;
begin
  if x < 0 then
    result := -x
  else
    result := x;
ensure
  result >= 0;
  (result = x) or (result = -x);
end;

end.
