MODULE BoundsCheck;

  PROCEDURE ReadAt* (IN nums: ARRAY OF INTEGER; index: INTEGER): INTEGER;
  BEGIN
    RETURN nums[index]
  END ReadAt;

  PROCEDURE TestValid* (): INTEGER;
    VAR nums: ARRAY 3 OF INTEGER;
  BEGIN
    nums[0] := 10; nums[1] := 20; nums[2] := 30;
    (* ReadAt(nums, 5) triggers a runtime index-out-of-bounds trap *)
    RETURN ReadAt(nums, 2)
  END TestValid;

END BoundsCheck.
