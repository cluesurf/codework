MODULE TopType;

IMPORT Fmt;

TYPE
  RefInt = REF INTEGER;
  RefBool = REF BOOLEAN;

PROCEDURE DescribeAny (value: REFANY): TEXT =
BEGIN
  TYPECASE value OF
  | RefInt (number) => RETURN Fmt.Int (number^);
  | TEXT (text) => RETURN text;
  | RefBool (flag) => RETURN Fmt.Bool (flag^);
  ELSE
    RETURN "other";
  END;
END DescribeAny;

VAR
  boxedInt := NEW (RefInt);
  boxedBool := NEW (RefBool);
BEGIN
  boxedInt^ := 42;
  boxedBool^ := TRUE;
  EVAL DescribeAny (boxedInt);
  EVAL DescribeAny ("ok");
  EVAL DescribeAny (boxedBool);
END TopType.
