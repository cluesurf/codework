static int probe_count = 0;
int probe_side_effect(void) { probe_count++; return 1; }
/*@ assigns \nothing;
  @ ensures \result != 0 <==> (divisor != 0 && dividend % divisor == 0);
  @*/
int safe_divides(int divisor, int dividend) {
  return divisor != 0 && (dividend % divisor == 0);
}
/*@ ensures \result == 0 && probe_count == \old(probe_count);
  @*/
int check_short_circuit(void) {
  int a = safe_divides(0, 10);
  int b = 1 || probe_side_effect();
  //@ assert b == 1;
  return a;
}
