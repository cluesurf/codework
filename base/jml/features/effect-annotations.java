class EffectAnnotations {
    /*@ public behavior
      @   assignable \nothing;
      @   ensures b != 0 ==> \result == a / b;
      @   signals (ArithmeticException) b == 0;
      @*/
    static int divideSafe(int a, int b) {
        if (b == 0) {
            throw new ArithmeticException("division by zero");
        }
        return a / b;
    }

    /*@ public normal_behavior
      @   assignable \nothing;
      @   ensures \result == a + b;
      @   pure
      @*/
    static int addExact(int a, int b) {
        return a + b;
    }

    public static void main(String[] args) {
        System.out.println(divideSafe(10, 2) + " " + addExact(3, 4));
    }
}
