program ShiftOperators;
var
  leftShift, arithRight: LongInt;
  logicRight: LongInt;
begin
  leftShift := 3 shl 2;            { 12 }
  arithRight := (-16) div 4;       { -4 }
  logicRight := LongInt(-16) shr 2; { 1073741820 }
  WriteLn(leftShift, ' ', arithRight, ' ', logicRight);
end.
