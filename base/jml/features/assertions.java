class Assertions {
    /*@ public normal_behavior
      @   requires denominator > 0;
      @   ensures \result == numerator / denominator;
      @   pure
      @*/
    static int positiveRatio(int numerator, int denominator) {
        //@ assert denominator > 0;
        assert denominator > 0 : "denominator must be positive";
        return numerator / denominator;
    }

    public static void main(String[] args) {
        System.out.println(positiveRatio(10, 2));
    }
}
