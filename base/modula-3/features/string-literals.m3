MODULE StringLiterals;

IMPORT Text;

CONST
  Greeting: TEXT = "Hello, \"world\"\n";

PROCEDURE GreetingLength (): INTEGER =
BEGIN
  RETURN Text.Length (Greeting);
END GreetingLength;

BEGIN
  EVAL GreetingLength ();
END StringLiterals.
