MODULE CheckedDowncasts;

IMPORT Text;

PROCEDURE StringLengthOrMinusOne (value: REFANY): INTEGER =
BEGIN
  IF ISTYPE (value, TEXT) THEN
    RETURN Text.Length (NARROW (value, TEXT));
  END;
  RETURN -1;
END StringLengthOrMinusOne;

VAR
  boxedNumber := NEW (REF INTEGER);
BEGIN
  boxedNumber^ := 42;
  EVAL StringLengthOrMinusOne ("hello");
  EVAL StringLengthOrMinusOne (boxedNumber);
END CheckedDowncasts.
