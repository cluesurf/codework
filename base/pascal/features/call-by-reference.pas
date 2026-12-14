{$mode objfpc}{$H+}
program CallByReference;

procedure SwapValues(var Left, Right: Integer);
var
  Saved: Integer;
begin
  Saved := Left;
  Left := Right;
  Right := Saved;
end;

var
  Alpha, Beta: Integer;
begin
  Alpha := 10;
  Beta := 25;
  SwapValues(Alpha, Beta);
  WriteLn(Alpha, ', ', Beta);
end.
