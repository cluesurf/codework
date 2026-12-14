LOCAL DIMENSION nums[4]
nums[1] = 3
nums[2] = 7
nums[3] = 4
nums[4] = 8
? first_even(@nums)  && 4

FUNCTION first_even(nums)
  EXTERNAL ARRAY nums
  LOCAL i
  FOR i = 1 TO ALEN(nums)
    IF nums[i] % 2 = 0
      RETURN nums[i]
    ENDIF
  ENDFOR
  RETURN -1
ENDFUNC
