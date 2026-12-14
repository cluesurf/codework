program ManualDeallocation;
type
  TIntArray = array[0..3] of Integer;
  PIntArray = ^TIntArray;
var
  arr: PIntArray;
  i, total: Integer;
begin
  New(arr);
  arr^[0] := 5; arr^[1] := 10; arr^[2] := 15; arr^[3] := 20;
  total := 0;
  for i := 0 to 3 do total := total + arr^[i];
  Dispose(arr);
  arr := nil;
  WriteLn(total); { 50 }
end.
