DEFINE !dynamic_slot ().
  !LET !slot = 10.
  INPUT PROGRAM.
    COMPUTE num_result = !slot + 5.
    !LET !slot = 'ten'.
    COMPUTE str_len = CHAR.LENGTH(!slot).
    END CASE.
    END FILE.
  END INPUT PROGRAM.
!ENDDEFINE.
!dynamic_slot.
LIST VARIABLES=num_result str_len.
EXECUTE.
