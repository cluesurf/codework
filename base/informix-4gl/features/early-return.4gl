MAIN
  DISPLAY first_even()
END MAIN

FUNCTION first_even()
  DEFINE nums ARRAY[5] OF INTEGER
  DEFINE i INTEGER
  LET nums[1] = 3
  LET nums[2] = 7
  LET nums[3] = 4
  LET nums[4] = 8
  LET nums[5] = 9
  FOR i = 1 TO 5
    IF (nums[i] MOD 2) = 0 THEN
      RETURN nums[i]
    END IF
  END FOR
  RETURN -1
END FUNCTION
