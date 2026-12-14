{$mode objfpc}{$H+}
program Monomorphization;

generic function AddPair<T>(Left, Right: T): T;
begin
  Result := Left + Right;
end;

var
  IntSum: Int32;
  FloatSum: Double;
begin
  IntSum := specialize AddPair<Int32>(4, 7);
  FloatSum := specialize AddPair<Double>(1.5, 3.0);
  WriteLn(IntSum, ' (size ', SizeOf(IntSum), ')');
  WriteLn(FloatSum:0:1, ' (size ', SizeOf(FloatSum), ')');
end.
