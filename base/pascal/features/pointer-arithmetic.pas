{$mode objfpc}{$H+}{$pointermath on}
program PointerArithmetic;

var
  Values: array[0..3] of Integer = (10, 20, 30, 40);
  BasePointer, TargetPointer: PInteger;
  Distance: PtrInt;
begin
  BasePointer := @Values[0];
  TargetPointer := BasePointer + 2;
  Distance := (BasePointer + 3) - BasePointer;
  WriteLn(TargetPointer^);
  WriteLn(Distance);
end.
