MODULE TypePatterns;

IMPORT Text;

TYPE
  IntBox = REF INTEGER;
  BoolBox = REF BOOLEAN;

PROCEDURE DescribeAny (obj: REFANY): INTEGER =
BEGIN
  TYPECASE obj OF
  | IntBox (n) => RETURN n^ * 2;
  | TEXT (s) => RETURN Text.Length (s);
  ELSE
    RETURN 0;
  END;
END DescribeAny;

VAR
  number := NEW (IntBox);
  flag := NEW (BoolBox);
BEGIN
  number^ := 21;
  flag^ := TRUE;
  EVAL DescribeAny (number);
  EVAL DescribeAny ("hello");
  EVAL DescribeAny (flag);
END TypePatterns.
