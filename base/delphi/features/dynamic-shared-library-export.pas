library MathExport;

function MultiplyValues(A, B: Int32): Int32; cdecl;
begin
  Result := A * B;
end;

exports
  MultiplyValues name 'multiplyValues';

begin
end.
