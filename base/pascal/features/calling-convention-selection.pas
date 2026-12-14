{$mode objfpc}{$H+}
program CallingConventionSelection;

type
  TCBinaryOperation = function(Left, Right: Int32): Int32; cdecl;

function AddIntegers(Left, Right: Int32): Int32; cdecl;
begin
  Result := Left + Right;
end;

function InvokeCAbi(Callback: TCBinaryOperation; A, B: Int32): Int32;
begin
  Result := Callback(A, B);
end;

begin
  WriteLn(InvokeCAbi(@AddIntegers, 19, 23));
end.
