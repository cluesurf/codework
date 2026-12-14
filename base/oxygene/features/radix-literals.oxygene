namespace RadixDemo;

method CheckRadices: Boolean;
begin
  var binVal := 0b101010;
  var octVal := 0o52;
  var hexVal := 0x2A;
  exit (binVal = 42) and (octVal = 42) and (hexVal = 42);
end;

end.
