  PROGRAM
  MAP
    MODULE('msvcrt.dll')
CAbs  PROCEDURE(LONG val),LONG,C,NAME('abs')
    END
  END

  CODE
  MESSAGE(CAbs(-42) & ', ' & CAbs(17))
