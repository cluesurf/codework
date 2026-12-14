func updateScore() : Int {
  var score : Int = 10;
  score := score + 15;
  assert (score == 25);
  score := 40;
  score
};

assert (updateScore() == 40);
