/*@ predicate in_range(integer score) = 0 < score <= 100;
  @*/
/*@ assigns \nothing;
  @ ensures \result != 0 <==> (0 < score <= 100);
  @*/
int in_range(int score) {
  return score > 0 && score <= 100;
}
