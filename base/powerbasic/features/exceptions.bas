#COMPILE EXE
#DIM ALL

FUNCTION ParsePositive(BYVAL text AS STRING) AS LONG
  LOCAL n AS LONG
  n = VAL(text)
  IF n <= 0 THEN ERROR 5
  FUNCTION = n
END FUNCTION

FUNCTION PBMAIN() AS LONG
  LOCAL res AS LONG
  TRY
    res = ParsePositive("-4")
  CATCH
    res = 0
  END TRY
  STDOUT FORMAT$(res) & " " & FORMAT$(ParsePositive("12"))
END FUNCTION
