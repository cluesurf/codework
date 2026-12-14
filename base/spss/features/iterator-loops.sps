INPUT PROGRAM.
  COMPUTE total_len = 0.
  DO REPEAT word = 'ant' 'bear' 'cat'.
    COMPUTE total_len = total_len + CHAR.LENGTH(word).
  END REPEAT.
  END CASE.
  END FILE.
END INPUT PROGRAM.
LIST VARIABLES=total_len.
EXECUTE.
