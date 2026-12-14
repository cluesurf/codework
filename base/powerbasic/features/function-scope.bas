#COMPILE EXE
#DIM ALL

FUNCTION PickLabel(BYVAL flag AS LONG) AS STRING
  IF flag <> 0 THEN
    LOCAL label AS STRING
    label = "enabled"
  ELSE
    label = "disabled"
  END IF
  FUNCTION = label
END FUNCTION

FUNCTION PBMAIN() AS LONG
  STDOUT PickLabel(1) & " " & PickLabel(0)
END FUNCTION
