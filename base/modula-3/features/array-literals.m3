MODULE ArrayLiterals;

TYPE
  PrimeSummary = RECORD
    length: INTEGER;
    first: INTEGER;
    last: INTEGER;
  END;

PROCEDURE InspectPrimes (): PrimeSummary =
CONST
  Primes = ARRAY [0..4] OF INTEGER {2, 3, 5, 7, 11};
BEGIN
  RETURN PrimeSummary {
    length := NUMBER (Primes),
    first := Primes[FIRST (Primes)],
    last := Primes[LAST (Primes)]
  };
END InspectPrimes;

BEGIN
  EVAL InspectPrimes ();
END ArrayLiterals.
