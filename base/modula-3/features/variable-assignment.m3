MODULE VariableAssignment;

PROCEDURE UpdateScore (): INTEGER =
VAR
  score: INTEGER := 10;
BEGIN
  score := score + 15;
  score := 40;
  RETURN score;
END UpdateScore;

BEGIN
  EVAL UpdateScore ();
END VariableAssignment.
