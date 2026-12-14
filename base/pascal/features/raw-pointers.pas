{$mode objfpc}{$H+}
program RawPointers;

var
  Count: Integer;
  CountPointer: ^Integer;
begin
  Count := 10;
  CountPointer := @Count;
  CountPointer^ := 25;
  WriteLn(Count);
end.
