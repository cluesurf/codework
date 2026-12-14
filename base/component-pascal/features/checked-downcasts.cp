MODULE CheckedDowncasts;

  TYPE
    StringBox* = POINTER TO RECORD text*: ARRAY 64 OF CHAR END;

  PROCEDURE StringLengthOrMinusOne* (value: ANYPTR): INTEGER;
  BEGIN
    WITH value: StringBox DO
      RETURN LEN(value.text$)
    ELSE
      RETURN -1
    END
  END StringLengthOrMinusOne;

END CheckedDowncasts.
