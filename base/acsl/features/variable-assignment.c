/*@ assigns \nothing;
  @ ensures \result == 40;
  @*/
int update_score(void) {
  int score = 10;
  score = score + 15;
  //@ assert score == 25;
  score = 40;
  return score;
}
