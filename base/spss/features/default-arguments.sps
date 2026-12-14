DEFINE !greet (name=!TOKENS(1) /punctuation=!DEFAULT('!') !TOKENS(1)).
  COMPUTE msg = CONCAT('Hello, ', !name, !punctuation).
!ENDDEFINE.
INPUT PROGRAM.
  STRING msg (A32) first_msg second_msg (A32).
  !greet name='Ada'.
  COMPUTE first_msg = msg.
  !greet name='Ada' punctuation='?'.
  COMPUTE second_msg = msg.
  END CASE.
  END FILE.
END INPUT PROGRAM.
LIST VARIABLES=first_msg second_msg.
EXECUTE.
