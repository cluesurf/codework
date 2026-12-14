INTERFACE Code;

TYPE
  SieveResult = RECORD
    count: LONGINT;
    lastPrime: LONGINT;
    sum: LONGINT;
  END;

PROCEDURE SievePrimes (limit: INTEGER): SieveResult;

END Code.
