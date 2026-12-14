class Preconditions {
    /*@ public normal_behavior
      @   requires divisor != 0;
      @   ensures \result == dividend / divisor;
      @   pure
      @*/
    static int safeDiv(int dividend, int divisor) {
        return dividend / divisor;
    }

    public static void main(String[] args) {
        int b = 2;
        if (b != 0) {
            System.out.println(safeDiv(10, b));
        }
        // Calling safeDiv(10, 0) violates the JML requires clause.
    }
}
