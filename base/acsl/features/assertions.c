/*@ requires denominator > 0;
  @ assigns \nothing;
  @ ensures \result == numerator / denominator;
  @*/
int positive_ratio(int numerator, int denominator) {
  //@ assert denominator > 0;
  return numerator / denominator;
}
