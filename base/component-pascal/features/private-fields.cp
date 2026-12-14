MODULE PrivateFields;

  TYPE
    SecretCounter* = POINTER TO RECORD
      count: INTEGER (* unexported: inaccessible outside this module *)
    END;

  PROCEDURE NewCounter* (): SecretCounter;
    VAR c: SecretCounter;
  BEGIN
    NEW(c); c.count := 0; RETURN c
  END NewCounter;

  PROCEDURE (c: SecretCounter) Next* (): INTEGER, NEW;
  BEGIN
    INC(c.count);
    RETURN c.count
  END Next;

END PrivateFields.
