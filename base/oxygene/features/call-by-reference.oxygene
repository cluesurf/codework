namespace CallByRefDemo;

method SwapValues(var left, right: Integer);
begin
  var tmp := left;
  left := right;
  right := tmp;
end;

method Run: tuple of (Integer, Integer);
begin
  var alpha := 10;
  var beta := 25;
  SwapValues(var alpha, var beta);
  exit (alpha, beta);
end;

end.
