class Test {
  /*@ requires a >= 0 && a <= 1000;
    @ ensures \result == true;
    @*/
  static boolean verifyRightIdentity(int a) {
    int sumZero = Code.addNat(a, 0);
    //@ assert sumZero == a;
    return sumZero == a;
  }

  /*@ requires a >= 0 && b >= 0 && a <= 1000 && b <= 1000;
    @ ensures \result == true;
    @*/
  static boolean verifyCommutativity(int a, int b) {
    int sumAB = Code.addNat(a, b);
    int sumBA = Code.addNat(b, a);
    //@ assert sumAB == sumBA;
    return sumAB == sumBA;
  }

  public static void main(String[] arguments) {
    //@ assert verifyRightIdentity(0);
    //@ assert verifyRightIdentity(7);
    //@ assert verifyCommutativity(3, 5);
    //@ assert verifyCommutativity(8, 2);
  }
}
