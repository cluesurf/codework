{$mode objfpc}{$H+}
program ShiftOperators;

var
  SignedValue: Int32;
  LeftShifted, ArithmeticRight: Int32;
  LogicalRight: UInt32;
begin
  SignedValue := -16;
  LeftShifted := 3 shl 2;
  ArithmeticRight := SarLongint(SignedValue, 2);
  LogicalRight := UInt32(SignedValue) shr 2;
  WriteLn('3 shl 2 = ', LeftShifted);
  WriteLn('sar(-16, 2) = ', ArithmeticRight);
  WriteLn('uint32(-16) shr 2 = ', LogicalRight);
end.
