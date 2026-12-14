PROC parsePositive(text)
  DEF val, len
  val, len := Val(text)
  IF (len = 0) OR (val <= 0) THEN Raise("BADN")
ENDPROC val

PROC safeParse(text) HANDLE
  DEF n
  n := parsePositive(text)
EXCEPT
  IF exception = "BADN" THEN RETURN 0
  ReThrow()
ENDPROC n
