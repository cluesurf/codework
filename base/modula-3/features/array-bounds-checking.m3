MODULE ArrayBoundsChecking;

PROCEDURE ReadAt (READONLY nums: ARRAY OF INTEGER; index: INTEGER): INTEGER =
BEGIN
  RETURN nums[index];
END ReadAt;

CONST
  Numbers = ARRAY [0..2] OF INTEGER {10, 20, 30};
BEGIN
  (* ReadAt (Numbers, 5) raises a mandatory checked runtime bounds error. *)
  EVAL ReadAt (Numbers, 2);
END ArrayBoundsChecking.
