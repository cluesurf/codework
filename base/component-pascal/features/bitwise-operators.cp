MODULE BitwiseOps;

  PROCEDURE Evaluate* (OUT bAnd, bOr, bXor, bNot: INTEGER);
    VAR maskA, maskB, mask4: SET;
  BEGIN
    maskA := BITS(0CH); (* 1100 *)
    maskB := BITS(0AH); (* 1010 *)
    mask4 := {0..3};
    bAnd := ORD(maskA * maskB); (* 8 *)
    bOr := ORD(maskA + maskB);  (* 14 *)
    bXor := ORD(maskA / maskB); (* 6 *)
    bNot := ORD(mask4 - maskA)  (* 3 *)
  END Evaluate;

END BitwiseOps.
