MODULE RadixLiterals;

CONST
  BinaryFortyTwo = 2_101010;
  OctalFortyTwo = 8_52;
  HexFortyTwo = 16_2A;

PROCEDURE AllEqualFortyTwo (): BOOLEAN =
BEGIN
  RETURN (BinaryFortyTwo = 42)
     AND (OctalFortyTwo = 42)
     AND (HexFortyTwo = 42);
END AllEqualFortyTwo;

BEGIN
  EVAL AllEqualFortyTwo ();
END RadixLiterals.
