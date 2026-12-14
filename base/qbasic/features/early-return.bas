DECLARE FUNCTION FirstEven% (nums() AS INTEGER)
DIM values(1 TO 4) AS INTEGER
values(1) = 3: values(2) = 7: values(3) = 8: values(4) = 10
PRINT FirstEven%(values())
END

FUNCTION FirstEven% (nums() AS INTEGER)
  DIM i AS INTEGER
  FOR i = LBOUND(nums) TO UBOUND(nums)
    IF (nums(i) MOD 2) = 0 THEN
      FirstEven% = nums(i)
      EXIT FUNCTION
    END IF
  NEXT i
  FirstEven% = -1
END FUNCTION
