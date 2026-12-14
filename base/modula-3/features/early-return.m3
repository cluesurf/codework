MODULE EarlyReturn;

PROCEDURE FirstEven (READONLY nums: ARRAY OF INTEGER): INTEGER =
BEGIN
  FOR i := FIRST (nums) TO LAST (nums) DO
    IF nums[i] MOD 2 = 0 THEN
      RETURN nums[i];
    END;
  END;
  RETURN -1;
END FirstEven;

CONST
  SampleA = ARRAY [0..3] OF INTEGER {1, 3, 8, 10};
  SampleB = ARRAY [0..2] OF INTEGER {1, 3, 5};
BEGIN
  EVAL FirstEven (SampleA);
  EVAL FirstEven (SampleB);
END EarlyReturn.
