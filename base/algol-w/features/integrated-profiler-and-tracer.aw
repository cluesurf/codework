COMMENT Compile with ALGOL W statement-count profiling and flow tracing ;
BEGIN
  INTEGER PROCEDURE FIB (INTEGER VALUE N);
    IF N <= 1 THEN N ELSE FIB(N - 1) + FIB(N - 2);

  INTEGER RESULT;
  RESULT := FIB(30);
  WRITE("FIB(30) = ", RESULT)
END.
