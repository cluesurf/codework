MODULE LexicalScope;

CONST
  Base = 10;

PROCEDURE AddBase (x: INTEGER): INTEGER =
BEGIN
  RETURN x + Base;
END AddBase;

PROCEDURE CallWithLocalBase (): INTEGER =
VAR
  Base: INTEGER := 100;
BEGIN
  EVAL Base;
  RETURN AddBase (5);
END CallWithLocalBase;

BEGIN
  EVAL CallWithLocalBase ();
END LexicalScope.
