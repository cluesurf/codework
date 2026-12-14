{$N+}
program FixedWidthIntegers;
var
  small: ShortInt;
  port: Word;
  counter: Comp;
begin
  small := 127;
  port := 65535;
  counter := 1000000000000.0;
  WriteLn(SizeOf(small), ' ', SizeOf(port), ' ', SizeOf(counter)); { 1 2 8 }
end.
