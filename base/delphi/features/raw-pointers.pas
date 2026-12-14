program RawPointers;

{$APPTYPE CONSOLE}

var
  Count: Integer;
  Ptr: PInteger;
begin
  Count := 10;
  Ptr := @Count;
  Ptr^ := 25;
  WriteLn(Count);
end.
