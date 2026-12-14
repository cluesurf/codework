PROC firstEven(nums:PTR TO LONG)
  DEF i
  FOR i := 0 TO ListLen(nums) - 1
    IF Mod(nums[i], 2) = 0 THEN RETURN nums[i]
  ENDFOR
ENDPROC -1
