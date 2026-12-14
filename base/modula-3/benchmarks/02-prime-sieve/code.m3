MODULE Code;

PROCEDURE SievePrimes (limit: INTEGER): SieveResult =
VAR
  res := SieveResult {0L, 0L, 0L};
  isPrime: REF ARRAY OF BOOLEAN;
  p, m: INTEGER;
BEGIN
  IF limit < 2 THEN
    RETURN res;
  END;

  isPrime := NEW (REF ARRAY OF BOOLEAN, limit + 1);
  isPrime[0] := FALSE;
  isPrime[1] := FALSE;
  FOR n := 2 TO limit DO
    isPrime[n] := TRUE;
  END;

  p := 2;
  WHILE VAL (p, LONGINT) * VAL (p, LONGINT) <= VAL (limit, LONGINT) DO
    IF isPrime[p] THEN
      m := p * p;
      WHILE m <= limit DO
        isPrime[m] := FALSE;
        INC (m, p);
      END;
    END;
    INC (p);
  END;

  FOR n := 2 TO limit DO
    IF isPrime[n] THEN
      INC (res.count);
      res.lastPrime := VAL (n, LONGINT);
      res.sum := res.sum + VAL (n, LONGINT);
    END;
  END;

  RETURN res;
END SievePrimes;

BEGIN
END Code.
