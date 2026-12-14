function updateScore
  output Integer finalScore;
protected
  Integer score := 10;
algorithm
  score := score + 15;
  score := 40;
  finalScore := score;
end updateScore;
