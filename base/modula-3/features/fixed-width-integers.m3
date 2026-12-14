MODULE FixedWidthIntegers;

TYPE
  Int8 = BITS 8 FOR [-128..127];
  UInt16 = BITS 16 FOR [0..65535];
  Int64 = BITS 64 FOR LONGINT;

VAR
  small: Int8 := 127;
  port: UInt16 := 65535;
  counter: Int64 := 1000000000000L;
BEGIN
  <* ASSERT BYTESIZE (Int8) = 1 *>
  <* ASSERT BYTESIZE (UInt16) = 2 *>
  <* ASSERT BYTESIZE (Int64) = 8 *>
  EVAL small;
  EVAL port;
  EVAL counter;
END FixedWidthIntegers.
