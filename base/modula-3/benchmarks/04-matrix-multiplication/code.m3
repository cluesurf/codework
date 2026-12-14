MODULE Code;

PROCEDURE MultiplyMatrices (n: INTEGER; a, b: RealBuffer): MatrixSummary =
VAR
  total := n * n;
  c := NEW (RealBuffer, total);
  rowI, rowK, mid: INTEGER;
  aik: LONGREAL;
  res: MatrixSummary;
BEGIN
  FOR idx := 0 TO total - 1 DO
    c[idx] := 0.0D0;
  END;

  FOR i := 0 TO n - 1 DO
    rowI := i * n;
    FOR k := 0 TO n - 1 DO
      aik := a[rowI + k];
      rowK := k * n;
      FOR j := 0 TO n - 1 DO
        c[rowI + j] := c[rowI + j] + aik * b[rowK + j];
      END;
    END;
  END;

  res.size := n;
  res.trace := 0.0D0;
  res.sum := 0.0D0;
  FOR i := 0 TO n - 1 DO
    res.trace := res.trace + c[i * n + i];
    rowI := i * n;
    FOR j := 0 TO n - 1 DO
      res.sum := res.sum + c[rowI + j];
    END;
  END;

  mid := n DIV 2;
  res.c00 := c[0];
  res.cmid := c[mid * n + mid];
  res.cnn := c[total - 1];
  RETURN res;
END MultiplyMatrices;

BEGIN
END Code.
