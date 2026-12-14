{$mode objfpc}{$H+}
program FixedWidthIntegers;

var
  Small: Int8;
  Port: UInt16;
  Counter: Int64;
begin
  Small := 127;
  Port := 65535;
  Counter := 1000000000000;
  WriteLn('Int8:   ', Small, ' (', SizeOf(Small), ' byte)');
  WriteLn('UInt16: ', Port, ' (', SizeOf(Port), ' bytes)');
  WriteLn('Int64:  ', Counter, ' (', SizeOf(Counter), ' bytes)');
end.
