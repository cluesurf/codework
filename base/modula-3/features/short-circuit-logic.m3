MODULE ShortCircuitLogic;

VAR
  probeCount: INTEGER := 0;

PROCEDURE ProbeSideEffect (): BOOLEAN =
BEGIN
  INC (probeCount);
  RETURN TRUE;
END ProbeSideEffect;

PROCEDURE SafeDivides (divisor, dividend: INTEGER): BOOLEAN =
BEGIN
  RETURN (divisor # 0) AND (dividend MOD divisor = 0);
END SafeDivides;

VAR
  dividesZero: BOOLEAN;
  shortOr: BOOLEAN;
BEGIN
  dividesZero := SafeDivides (0, 10);
  shortOr := TRUE OR ProbeSideEffect ();
  EVAL dividesZero;
  EVAL shortOr;
END ShortCircuitLogic.
