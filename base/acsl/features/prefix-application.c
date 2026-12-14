/*@ logic integer add(integer x, integer y) = x + y;
  @ logic integer mul(integer x, integer y) = x * y;
  @ lemma scaled_val: mul(add(3, 4), 5) == 35;
  @*/
/*@ assigns \nothing;
  @ ensures \result == mul(add(a, b), c);
  @*/
int compute_scaled(int a, int b, int c) {
  return (a + b) * c;
}
