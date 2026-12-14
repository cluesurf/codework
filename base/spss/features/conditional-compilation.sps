DEFINE !platform_sep (target=!TOKENS(1)).
  STRING sep (A2).
  !IF (!target = 'windows') !THEN
    COMPUTE sep = '\'.
  !ELSE
    COMPUTE sep = '/'.
  !IFEND
!ENDDEFINE.
INPUT PROGRAM.
  !platform_sep target='unix'.
  END CASE.
  END FILE.
END INPUT PROGRAM.
LIST VARIABLES=sep.
EXECUTE.
