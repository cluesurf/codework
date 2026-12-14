/*@ logic integer square_sum_logic(integer a, integer b) =
  @   a * a + b * b;
  @*/
/*@ requires -10000 <= a <= 10000 && -10000 <= b <= 10000;
  @ assigns \nothing;
  @ ensures \result == square_sum_logic(a, b);
  @*/
int square_sum(int a, int b) {
  return a * a + b * b;
}
