PROC checkRadix()
  DEF binVal = %101010
  DEF octVal = 5 * 8 + 2  -> octal 52 in base 8
  DEF hexVal = $2A
ENDPROC (binVal = 42) AND (octVal = 42) AND (hexVal = 42)
