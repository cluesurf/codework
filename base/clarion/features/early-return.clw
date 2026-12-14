  PROGRAM
  MAP
FirstEven PROCEDURE(),LONG
  END
nums LONG,DIM(4)

  CODE
  nums[1] = 3; nums[2] = 7; nums[3] = 8; nums[4] = 10
  MESSAGE(FirstEven())

FirstEven PROCEDURE()
i LONG
  CODE
  LOOP i = 1 TO 4
    IF nums[i] % 2 = 0
      RETURN nums[i]
    END
  END
  RETURN -1
