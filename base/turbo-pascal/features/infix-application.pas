program InfixApplication;

function Divides(a, b: Integer): Boolean;
begin
  Divides := (b mod a) = 0;
end;

begin
  WriteLn(Divides(3, 12));  { True via infix mod and = }
  WriteLn((12 mod 3) = 0);  { True }
end.
