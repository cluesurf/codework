MODULE OutputParams;

  PROCEDURE TryParsePort* (IN text: ARRAY OF CHAR; OUT port: INTEGER): BOOLEAN;
    VAR i, acc: INTEGER; ch: CHAR;
  BEGIN
    port := 0; acc := 0; i := 0;
    IF text[0] = 0X THEN RETURN FALSE END;
    WHILE text[i] # 0X DO
      ch := text[i];
      IF (ch < '0') OR (ch > '9') THEN RETURN FALSE END;
      acc := acc * 10 + (ORD(ch) - ORD('0'));
      INC(i)
    END;
    port := acc;
    RETURN TRUE
  END TryParsePort;

END OutputParams.
