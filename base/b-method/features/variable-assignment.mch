IMPLEMENTATION ScoreTracker_i
REFINES ScoreTracker
CONCRETE_VARIABLES score
INITIALISATION
  score := 10
OPERATIONS
  finalScore <-- updateScore =
  BEGIN
    score := score + 15;
    score := 40;
    finalScore := score
  END
END
