DECLARE FUNCTION PickLabel$ (flag AS INTEGER)
PRINT PickLabel$(-1)
END

FUNCTION PickLabel$ (flag AS INTEGER)
  IF flag <> 0 THEN
    DIM label AS STRING
    label = "enabled"
  END IF
  PickLabel$ = label
END FUNCTION
