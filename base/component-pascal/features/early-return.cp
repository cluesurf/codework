MODULE EarlyReturn;

  PROCEDURE FirstEven* (IN nums: ARRAY OF INTEGER): INTEGER;
    VAR i: INTEGER;
  BEGIN
    FOR i := 0 TO LEN(nums) - 1 DO
      IF nums[i] MOD 2 = 0 THEN
        RETURN nums[i]
      END
    END;
    RETURN -1
  END FirstEven;

END EarlyReturn.
