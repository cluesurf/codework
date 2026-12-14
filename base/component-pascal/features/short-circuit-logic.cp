MODULE ShortCircuitLogic;

  VAR
    probeCount*: INTEGER;

  PROCEDURE SafeDivides* (divisor, dividend: INTEGER): BOOLEAN;
  BEGIN
    RETURN (divisor # 0) & (dividend MOD divisor = 0)
  END SafeDivides;

  PROCEDURE ProbeSideEffect (): BOOLEAN;
  BEGIN
    INC(probeCount);
    RETURN TRUE
  END ProbeSideEffect;

  PROCEDURE Verify* (): BOOLEAN;
    VAR a, b: BOOLEAN;
  BEGIN
    probeCount := 0;
    a := SafeDivides(0, 10);
    b := TRUE OR ProbeSideEffect();
    RETURN (~a) & b & (probeCount = 0)
  END Verify;

END ShortCircuitLogic.
