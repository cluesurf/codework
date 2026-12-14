MODULE StringConcatenation;

PROCEDURE JoinName (first, separator, last: TEXT): TEXT =
VAR
  fullName: TEXT;
BEGIN
  fullName := first & separator & last;
  RETURN fullName;
END JoinName;

BEGIN
  EVAL JoinName ("Ada", " ", "Lovelace");
  EVAL "v" & "2";
END StringConcatenation.
