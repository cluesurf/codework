program ShiftOperators;

{$APPTYPE CONSOLE}

function ArithmeticRightShift(Value: Int32; Bits: Byte): Int32;
var
  Shifted, SignFill: UInt32;
begin
  Shifted := UInt32(Value) shr Bits;
  if Value < 0 then
  begin
    SignFill := not (UInt32($FFFFFFFF) shr Bits);
    Result := Int32(Shifted or SignFill);
  end
  else
    Result := Int32(Shifted);
end;

begin
  WriteLn('left=', 3 shl 2);
  WriteLn('arith=', ArithmeticRightShift(-16, 2));
  WriteLn('logical=', UInt32(Int32(-16)) shr 2);
end.
