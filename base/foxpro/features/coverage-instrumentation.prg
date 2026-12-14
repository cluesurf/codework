SET COVERAGE TO coverage.log
? classify(5)  && only positive branch runs
SET COVERAGE TO

FUNCTION classify(n)
  IF n > 0
    RETURN "positive"
  ELSE
    RETURN "non-positive"
  ENDIF
ENDFUNC
