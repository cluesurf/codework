class PureFunctions {
    /*@ public normal_behavior
      @   assignable \nothing;
      @   ensures \result == a * a + b * b;
      @   pure
      @*/
    static int squareSum(int a, int b) {
        // Console I/O or field mutation here violates JML's pure / assignable \nothing contract.
        return a * a + b * b;
    }

    public static void main(String[] args) {
        //@ assert squareSum(3, 4) == 25;
        System.out.println(squareSum(3, 4));
    }
}
