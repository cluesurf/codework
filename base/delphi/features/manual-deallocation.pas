program ManualDeallocation;

{$APPTYPE CONSOLE}
{$POINTERMATH ON}

var
  Values: PInteger;
  I, Total: Integer;
begin
  GetMem(Values, 4 * SizeOf(Integer));
  try
    Values[0] := 5;
    Values[1] := 10;
    Values[2] := 15;
    Values[3] := 20;
    Total := 0;
    for I := 0 to 3 do
      Inc(Total, Values[I]);
    WriteLn(Total);
  finally
    FreeMem(Values);
    Values := nil;
  end;
end.
