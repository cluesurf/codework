{$mode objfpc}{$H+}
library MathExport;

function MultiplyValues(A, B: Int32): Int32; cdecl; export;
begin
  Result := A * B;
end;

exports
  MultiplyValues name 'multiplyValues';

end.
