proc finalScore(): int {
  var score = 10;
  score = score + 15;
  score = 40;
  return score;
}

assert(finalScore() == 40);
writeln(finalScore());
