? safeParse("-4")  && 0
? safeParse("12")  && 12

FUNCTION parsePositive(text)
  LOCAL num
  num = VAL(text)
  IF num <= 0
    THROW "Input must be positive"
  ENDIF
  RETURN num
ENDFUNC

FUNCTION safeParse(text)
  LOCAL loEx
  TRY
    RETURN parsePositive(text)
  CATCH TO loEx
    RETURN 0
  ENDTRY
ENDFUNC
