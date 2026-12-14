DATABASE company

MAIN
  DEFINE emp_name CHAR(20)
  DEFINE unknown_eq, null_and_false, null_or_true SMALLINT

  LET unknown_eq = (NULL = NULL)
  LET null_and_false = (NULL AND FALSE)
  LET null_or_true = (NULL OR TRUE)
  DISPLAY unknown_eq, " ", null_and_false, " ", null_or_true
  DECLARE bonus_curs CURSOR FOR
    SELECT name FROM employees WHERE bonus <> 10
  FOREACH bonus_curs INTO emp_name
    DISPLAY emp_name CLIPPED
  END FOREACH
END MAIN
