/*@ predicate divides(integer a, integer b) =
  @   a != 0 && (b % a == 0);
  @ lemma three_divides_twelve: divides(3, 12);
  @*/
/*@ requires a != 0;
  @ assigns \nothing;
  @ ensures \result != 0 <==> divides(a, b);
  @*/
int divides_c(int a, int b) {
  return (b % a) == 0;
}
