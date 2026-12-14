program RawPointers;
var
  count: Integer;
  ptr: ^Integer;
begin
  count := 10;
  ptr := @count;
  ptr^ := 25;
  WriteLn(count); { 25 }
end.
