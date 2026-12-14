{$mode objfpc}{$H+}
program ExternalSymbolNaming;

function ComputeTotal(A, B: Int32): Int32; cdecl; public name 'math_sum_v1';
begin
  Result := A + B;
end;

function ImportedSum(A, B: Int32): Int32; cdecl; external name 'math_sum_v1';

begin
  WriteLn(ImportedSum(11, 9));
end.
