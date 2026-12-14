MODULE Slices;

PROCEDURE SumSlice (READONLY items: ARRAY OF INTEGER): INTEGER =
VAR
  total: INTEGER := 0;
BEGIN
  FOR i := FIRST (items) TO LAST (items) DO
    total := total + items[i];
  END;
  RETURN total;
END SumSlice;

VAR
  numbers := ARRAY [0..4] OF INTEGER {10, 20, 30, 40, 50};
  middleTotal: INTEGER;
BEGIN
  (* SUBARRAY borrows elements at indices 1, 2, 3 without copying. *)
  middleTotal := SumSlice (SUBARRAY (numbers, 1, 3));
  <* ASSERT middleTotal = 90 *>
END Slices.
