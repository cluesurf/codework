MODULE RadixLiterals;

  PROCEDURE CheckFortyTwo* (): BOOLEAN;
    VAR
      decVal, hexVal, bitVal, octVal: INTEGER;
  BEGIN
    decVal := 42;
    hexVal := 2AH;
    bitVal := ORD({1, 3, 5});
    octVal := 5 * 8 + 2;
    RETURN (decVal = hexVal) & (hexVal = bitVal) & (bitVal = octVal)
  END CheckFortyTwo;

END RadixLiterals.
