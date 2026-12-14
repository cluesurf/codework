program CallByReference;

procedure SwapValues(var left, right: Integer);
var
  saved: Integer;
begin
  saved := left;
  left := right;
  right := saved;
end;

var
  alpha, beta: Integer;
begin
  alpha := 10;
  beta := 25;
  SwapValues(alpha, beta);
  WriteLn(alpha, ' ', beta); { 25 10 }
end.
