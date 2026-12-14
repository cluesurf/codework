class LineComments {
    // Computes twice the input integer under a JML postcondition.
    //@ requires Integer.MIN_VALUE / 2 <= n && n <= Integer.MAX_VALUE / 2;
    //@ ensures \result == 2 * n;
    //@ pure
    static int doubleValue(int n) {
        return 2 * n; // multiply input by 2
    }

    public static void main(String[] args) {
        System.out.println(doubleValue(6) + " " + doubleValue(-3));
    }
}
