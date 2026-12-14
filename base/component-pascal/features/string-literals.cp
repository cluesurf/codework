MODULE StringLiterals;

  CONST
    Quote = 22X;
    LineFeed = 0AX;

  PROCEDURE BuildGreeting* (OUT result: ARRAY OF CHAR);
    VAR greeting: ARRAY 32 OF CHAR;
  BEGIN
    greeting := "Hello, " + Quote + "world" + Quote + LineFeed;
    ASSERT(greeting[LEN(greeting$) - 1] = LineFeed);
    result := greeting$
  END BuildGreeting;

END StringLiterals.
