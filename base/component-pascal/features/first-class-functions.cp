MODULE FirstClassFunctions;

  TYPE
    IntOp = PROCEDURE (x: INTEGER): INTEGER;

  PROCEDURE AddOne (x: INTEGER): INTEGER;
  BEGIN RETURN x + 1 END AddOne;

  PROCEDURE Square (x: INTEGER): INTEGER;
  BEGIN RETURN x * x END Square;

  PROCEDURE RunPipeline* (): INTEGER;
    VAR ops: ARRAY 2 OF IntOp; i, value: INTEGER;
  BEGIN
    ops[0] := AddOne; ops[1] := Square; value := 3;
    FOR i := 0 TO 1 DO value := ops[i](value) END;
    RETURN value
  END RunPipeline;

END FirstClassFunctions.
