program FixedWidthIntegers;

{$APPTYPE CONSOLE}

var
  Small: Int8;
  Port: UInt16;
  Counter: Int64;
begin
  Small := 127;
  Port := 65535;
  Counter := 1000000000000;
  WriteLn('Int8=', Small, ' bytes=', SizeOf(Small));
  WriteLn('UInt16=', Port, ' bytes=', SizeOf(Port));
  WriteLn('Int64=', Counter, ' bytes=', SizeOf(Counter));
end.
