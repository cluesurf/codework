computeScore() {
  auto score;
  score = 10;
  score = score + 15;
  score = 40;
  return(score);
}

main() {
  extrn printf;
  printf("%d*n", computeScore());
}
