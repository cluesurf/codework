MODULE DefaultArguments;

PROCEDURE Greet (name: TEXT; punctuation: TEXT := "!"): TEXT =
BEGIN
  RETURN "Hello, " & name & punctuation;
END Greet;

BEGIN
  EVAL Greet ("Ada");
  EVAL Greet ("Ada", "?");
END DefaultArguments.
