class Code {
  /*@ public normal_behavior
    @   requires a >= 0 && b >= 0;
    @   requires a <= 1000 && b <= 1000;
    @   ensures \result == a + b;
    @   pure
    @*/
  static int addNat(int a, int b) {
    int remaining = a;
    int total = b;

    //@ loop_invariant 0 <= remaining && remaining <= a;
    //@ loop_invariant total == b + (a - remaining);
    //@ decreases remaining;
    while (remaining > 0) {
      total = total + 1;
      remaining = remaining - 1;
    }
    return total;
  }
}
