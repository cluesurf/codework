MODULE MemorySafety;

  PROCEDURE SumSlice (IN slice: ARRAY OF INTEGER): INTEGER;
    VAR i, total: INTEGER;
  BEGIN
    total := 0;
    FOR i := 0 TO LEN(slice) - 1 DO INC(total, slice[i]) END;
    RETURN total
  END SumSlice;

  PROCEDURE Demo* (): INTEGER;
    VAR nums: ARRAY 3 OF INTEGER; total: INTEGER;
  BEGIN
    nums[0] := 10; nums[1] := 20; nums[2] := 30;
    total := SumSlice(nums);
    nums[0] := total;
    RETURN nums[0]
  END Demo;

END MemorySafety.
