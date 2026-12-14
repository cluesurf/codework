MODULE VariableAssignment;

  PROCEDURE FinalScore* (): INTEGER;
    VAR score: INTEGER;
  BEGIN
    score := 10;
    score := score + 15;
    score := 40;
    RETURN score
  END FinalScore;

END VariableAssignment.
