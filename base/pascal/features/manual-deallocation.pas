{$mode objfpc}{$H+}{$pointermath on}
program ManualDeallocation;

var
  Data: PInteger;
  Index, Total: Integer;
begin
  Data := GetMem(4 * SizeOf(Integer));
  Data[0] := 5;
  Data[1] := 10;
  Data[2] := 15;
  Data[3] := 20;

  Total := 0;
  for Index := 0 to 3 do
    Inc(Total, Data[Index]);

  FreeMem(Data);
  Data := nil;
  WriteLn(Total);
end.
