namespace FixedWidthDemo;

method ByteWidths: tuple of (Integer, Integer, Integer);
begin
  var small: Int8 := 127;
  var port: UInt16 := 65535;
  var counter: Int64 := 1000000000000;
  exit (sizeOf(small), sizeOf(port), sizeOf(counter));
end;

end.
