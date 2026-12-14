DEFINE !sigil_total ().
  !LET !count = 2.
  !LET !scores = '10 20'.
  !LET !len = 0.
  !DO !item !IN (!scores)
    !LET !len = !LENGTH(!CONCAT(!BLANKS(!len), 'x')).
  !DOEND
  INPUT PROGRAM.
    COMPUTE total = !count + !len.
    COMPUTE row_id = $CASENUM.
    END CASE.
    END FILE.
  END INPUT PROGRAM.
!ENDDEFINE.
!sigil_total.
LIST VARIABLES=row_id total.
EXECUTE.
