MODULE LexicalScope;

  VAR
    base: INTEGER;

  PROCEDURE AddBase* (x: INTEGER): INTEGER;
  BEGIN
    RETURN x + base
  END AddBase;

  PROCEDURE Caller* (): INTEGER;
    VAR base: INTEGER;
  BEGIN
    base := 100;
    RETURN AddBase(5)
  END Caller;

BEGIN
  base := 10
END LexicalScope.
