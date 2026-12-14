{$mode objfpc}{$H+}
program FloatingPointNumbers;

uses
  Math;

function CircleArea(Radius: Double): Double;
begin
  Result := 3.141592653589793 * Radius * Radius;
end;

var
  Zero, InfValue, NanValue: Double;
begin
  SetExceptionMask([exInvalidOp, exZeroDivide, exOverflow]);
  Zero := 0.0;
  InfValue := 1.0 / Zero;
  NanValue := Zero / Zero;
  WriteLn(CircleArea(2.5):0:15);
  WriteLn('isInfinite: ', IsInfinite(InfValue));
  WriteLn('isNaN: ', IsNan(NanValue));
end.
