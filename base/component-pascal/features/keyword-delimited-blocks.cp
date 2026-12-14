MODULE SignCheck;

  PROCEDURE ClassifySign* (n: INTEGER; OUT label: ARRAY OF CHAR);
  BEGIN
    IF n > 0 THEN
      label := "positive"
    ELSIF n < 0 THEN
      label := "negative"
    ELSE
      label := "zero"
    END
  END ClassifySign;

END SignCheck.
