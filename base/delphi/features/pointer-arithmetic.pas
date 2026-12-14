program PointerArithmetic;

{$APPTYPE CONSOLE}
{$POINTERMATH ON}

var
  Values: array[0..3] of Integer = (10, 20, 30, 40);
  Ptr: PInteger;
begin
  Ptr := @Values[0];
  WriteLn((Ptr + 2)^);
  WriteLn((Ptr + 3) - Ptr);
end.
