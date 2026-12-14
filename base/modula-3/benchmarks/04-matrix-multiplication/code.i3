INTERFACE Code;

TYPE
  RealBuffer = REF ARRAY OF LONGREAL;

  MatrixSummary = RECORD
    size: INTEGER;
    trace: LONGREAL;
    sum: LONGREAL;
    c00: LONGREAL;
    cmid: LONGREAL;
    cnn: LONGREAL;
  END;

PROCEDURE MultiplyMatrices (n: INTEGER; a, b: RealBuffer): MatrixSummary;

END Code.
